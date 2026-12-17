import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';
import '../../core/network/result.dart';
import '../auth/session_store.dart';
import 'draft_store.dart';
import 'local_draft.dart';
import 'models.dart';
import 'reports_repository.dart';

typedef QueueEvent = ({
  String scope,
  String localId,
  SyncIntent intent,
  String? remoteId,
});

@lazySingleton
class SyncQueue {
  SyncQueue(this._store, this._reports, this._session, this._connectivity)
    : _check = null,
      _now = DateTime.now;
  SyncQueue.withCheck(
    this._store,
    this._reports,
    this._session,
    this._check, {
    DateTime Function()? now,
  }) : _connectivity = Connectivity(),
       _now = now ?? DateTime.now;
  final Future<bool> Function()? _check;
  final DateTime Function() _now;
  int get _time => _now().millisecondsSinceEpoch;

  final DraftStore _store;
  final ReportsRepository _reports;
  final SessionStore _session;
  final Connectivity _connectivity;
  final completed = StreamController<QueueEvent>.broadcast();
  final busy = StreamController<bool>.broadcast();
  StreamSubscription<List<ConnectivityResult>>? _net;
  StreamSubscription<Object?>? _auth;
  Timer? _timer;
  Future<void>? _running;
  bool _active = true;
  bool get running => _running != null;

  void start() {
    _net ??= _connectivity.onConnectivityChanged.listen(
      (_) => unawaited(run()),
    );
    _auth ??= _session.changes.stream.listen((_) => unawaited(run()));
    _timer ??= Timer.periodic(
      const Duration(seconds: 25),
      (_) => unawaited(run()),
    );
    unawaited(run());
  }

  void setActive(bool value) {
    _active = value;
    if (value) unawaited(run());
  }

  Future<void> run() {
    if (!_active || _session.current == null) return Future.value();
    return _running ??= _drain().whenComplete(() {
      _running = null;
      busy.add(false);
    });
  }

  Future<void> _drain() async {
    try {
      final scope = _session.current!.scope;
      final pending = (await _store.list(
        scope,
      )).where((d) => d.queued && d.blocked == null).toList().reversed;
      if (pending.isEmpty ||
          !await (_check?.call() ??
              _connectivity.checkConnectivity().then(
                (r) => !r.contains(ConnectivityResult.none),
              ))) {
        return;
      }
      busy.add(true);
      for (final draft in pending) {
        if (_session.current?.scope != scope || !_active) return;
        final latest = await _store.get(scope, draft.id);
        if (latest == null || !latest.queued || latest.blocked != null) {
          continue;
        }
        if (!await _process(latest)) return;
      }
    } catch (_) {
      // An unavailable local database or token leaves the last durable checkpoint intact.
    }
  }

  Future<bool> _process(LocalDraft start) async {
    var row = start;
    if (row.inFlight != null) {
      // After a crash, wait for the previous tab's bounded request. A caught
      // error releases the claim immediately or records a Retry-After deadline.
      if ((row.startedAt != null && _time - row.startedAt! < 180000) ||
          (row.retryNotBefore != null && _time < row.retryNotBefore!)) {
        return true;
      }
      if (!_keyed(row.inFlight!)) return _recover(row);
      if (row.attemptKey == null) {
        // A pre-M6 request may have committed without a key. It cannot be replayed.
        return _store.claim(row, row.copyWith(blocked: FailureKind.uncertain));
      }
    }
    if (!row.ready) {
      return _store.claim(row, row.copyWith(blocked: FailureKind.invalid));
    }
    try {
      await _session.forRequest(scope: row.scope);
    } catch (_) {
      return false;
    }
    // Check gateway reachability and ownership for fresh work. An in-flight
    // replay must bypass this check: its original revision can now be stale.
    if (!row.delivered && row.inFlight == null && row.verifyRevision != true) {
      if (row.remoteId == null) {
        try {
          final engineer = await _reports.engineer(row.scope);
          if (engineer.id != row.engineerId) {
            return _store.claim(
              row,
              row.copyWith(blocked: FailureKind.conflict),
            );
          }
        } catch (e) {
          return _handleReadFailure(row, e);
        }
      } else {
        final next = await _verifyCurrent(row);
        if (next == null) return false;
        row = next;
      }
      if (row.blocked != null) return true;
    }

    while (_active && _session.current?.scope == row.scope) {
      final photos = await _store.photos(row.scope, row.id);
      final step =
          row.inFlight ??
          (row.remoteId == null
              ? SyncStep.create
              : row.dirty
              ? SyncStep.update
              : photos.isNotEmpty
              ? SyncStep.photo
              : row.intent == SyncIntent.submit && !row.delivered
              ? SyncStep.submit
              : null);
      if (step == null) {
        if (row.intent == SyncIntent.submit) {
          if (!await _store.remove(row)) return true;
        } else if (!await _store.claim(
          row,
          row.copyWith(intent: SyncIntent.local, verifyRevision: null),
        )) {
          return true;
        }
        completed.add((
          scope: row.scope,
          localId: row.id,
          intent: row.intent,
          remoteId: row.remoteId,
        ));
        return true;
      }
      if (row.verifyRevision == true && row.inFlight == null) {
        final next = await _verifyCurrent(row);
        if (next == null) return false;
        if (next.blocked != null) return true;
        row = next;
      }
      final replay = row.inFlight != null;
      final photo = step == SyncStep.photo
          ? (replay
                ? photos
                      .where((p) => p.photoId == row.attemptPhotoId)
                      .firstOrNull
                : photos.firstOrNull)
          : null;
      if (step == SyncStep.photo && photo == null) {
        // Never substitute another photo/bytes under a durable key.
        return _store.claim(row, row.copyWith(blocked: FailureKind.storage));
      }
      final marked = row.copyWith(
        inFlight: step,
        startedAt: _time,
        attemptKey: _keyed(step) ? row.attemptKey ?? const Uuid().v4() : null,
        attemptPhotoId: photo?.photoId,
        retryNotBefore: null,
      );
      if (!await _store.claim(row, marked)) return true;
      final confirmed = marked.copyWith(
        inFlight: null,
        startedAt: null,
        attemptKey: null,
        attemptPhotoId: null,
        verifyRevision: replay ? true : null,
      );
      try {
        switch (step) {
          case SyncStep.create:
            final posted = await _reports.create(
              row.scope,
              row.projectId!,
              row.engineerId!,
              row.draft,
              idempotencyKey: marked.attemptKey,
            );
            row = confirmed.copyWith(
              remoteId: posted.id,
              revision: posted.revision,
              dirty: false,
            );
            if (!await _store.claim(marked, row)) return true;
          case SyncStep.update:
            final posted = await _reports.update(
              row.scope,
              row.remoteId!,
              row.revision!,
              row.draft,
            );
            row = confirmed.copyWith(revision: posted.revision, dirty: false);
            if (!await _store.claim(marked, row)) return true;
          case SyncStep.photo:
            final receipt = await _reports.upload(
              row.scope,
              row.remoteId!,
              row.revision!,
              photo!.name,
              photo.mime,
              photo.bytes,
              idempotencyKey: marked.attemptKey,
            );
            row = confirmed.copyWith(
              revision: receipt.revision,
              uploadedAttachmentIds: [
                ...row.uploadedAttachmentIds,
                receipt.attachmentId,
              ],
            );
            if (!await _store.confirmPhoto(marked, row, photo.photoId)) {
              return true;
            }
          case SyncStep.submit:
            final posted = await _reports.submit(
              row.scope,
              row.remoteId!,
              row.revision!,
            );
            row = confirmed.copyWith(
              revision: posted.revision,
              delivered: true,
            );
            if (!await _store.claim(marked, row)) return true;
        }
      } catch (e) {
        final f = failureOf(e);
        if (_keyed(step)) return _retryKeyed(marked, f, replay: replay);
        if (f.kind == FailureKind.offline ||
            f is ApiFailure && f.status == 429) {
          await _store.claim(marked, confirmed);
          return false;
        }
        if (_rejected(f)) {
          return _store.claim(marked, confirmed.copyWith(blocked: f.kind));
        }
        return _recover(marked);
      }
    }
    return false;
  }

  static bool _keyed(SyncStep step) =>
      step == SyncStep.create || step == SyncStep.photo;

  static bool _rejected(Failure f) =>
      f is ApiFailure &&
      switch (f.kind) {
        FailureKind.auth => true,
        FailureKind.forbidden ||
        FailureKind.missing ||
        FailureKind.conflict ||
        FailureKind.invalid => f.status != null,
        _ => false,
      };

  Future<bool> _retryKeyed(
    LocalDraft marked,
    Failure f, {
    required bool replay,
  }) async {
    final waiting = marked.copyWith(startedAt: null);
    if (f is ApiFailure && f.status == 409) {
      if (f.code == 'SITE_REPORTS_IDEMPOTENCY_KEY_CONFLICT') {
        return _store.claim(
          marked,
          waiting.copyWith(blocked: FailureKind.idempotencyConflict),
        );
      }
      if (f.code == 'SITE_REPORTS_IDEMPOTENCY_RETRY') {
        final delay = f.retryAfter ?? const Duration(seconds: 1);
        await _store.claim(
          marked,
          waiting.copyWith(retryNotBefore: _time + delay.inMilliseconds),
        );
        return false;
      }
      // No receipt was found and this attachment write was rejected. Read the
      // current report, but don't rebase the upload or overwrite newer edits.
      if (marked.inFlight == SyncStep.photo) {
        try {
          await _reports.get(marked.scope, marked.remoteId!);
        } catch (e) {
          if (await _handleReadFailure(marked, e)) return true;
          await _store.claim(marked, waiting);
          return false;
        }
      }
    }
    if (_rejected(f)) {
      final stopped = replay
          ? waiting
          : waiting.copyWith(
              inFlight: null,
              attemptKey: null,
              attemptPhotoId: null,
            );
      return _store.claim(marked, stopped.copyWith(blocked: f.kind));
    }
    // Timeout, ambiguous/malformed response, 5xx or rate limit. Freeze the
    // original input in the queue; the next run sends the same key and input.
    await _store.claim(marked, waiting);
    return false;
  }

  Future<LocalDraft?> _verifyCurrent(LocalDraft row) async {
    try {
      final current = (await _reports.get(row.scope, row.remoteId!)).report;
      final next = row.copyWith(
        verifyRevision: null,
        blocked:
            current.revision != row.revision ||
                current.status != ReportStatus.draft
            ? FailureKind.conflict
            : null,
      );
      if (next != row && !await _store.claim(row, next)) return null;
      return next;
    } catch (e) {
      if (await _handleReadFailure(row, e)) {
        return row.copyWith(blocked: failureOf(e).kind);
      }
      return null;
    }
  }

  Future<bool> _handleReadFailure(LocalDraft row, Object error) async {
    final f = failureOf(error);
    if (f.kind == FailureKind.missing || f.kind == FailureKind.forbidden) {
      return _store.claim(row, row.copyWith(blocked: f.kind));
    }
    return false;
  }

  Future<bool> _recover(LocalDraft row) async {
    try {
      final remote = (await _reports.get(row.scope, row.remoteId!)).report;
      if (row.inFlight == SyncStep.submit &&
          remote.status != ReportStatus.draft) {
        return _store.claim(
          row,
          row.copyWith(
            revision: remote.revision,
            delivered: true,
            inFlight: null,
            startedAt: null,
          ),
        );
      }
      if (remote.status == ReportStatus.draft &&
          remote.revision == row.revision) {
        // The revision guard prevents repeating an already committed update/submit.
        return _store.claim(row, row.copyWith(inFlight: null, startedAt: null));
      }
      return _store.claim(row, row.copyWith(blocked: FailureKind.conflict));
    } catch (_) {
      return false;
    }
  }
}
