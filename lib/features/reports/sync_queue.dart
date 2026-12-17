import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';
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
    : _check = null;
  SyncQueue.withCheck(this._store, this._reports, this._session, this._check)
    : _connectivity = Connectivity();
  final Future<bool> Function()? _check;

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
      // A different tab may still own this request. Each request is bounded;
      // after this window the marker is eligible for crash recovery.
      if (row.startedAt != null &&
          DateTime.now().millisecondsSinceEpoch - row.startedAt! < 180000) {
        return true;
      }
      return _recover(row);
    }
    if (!row.ready) {
      await _store.put(row.copyWith(blocked: FailureKind.invalid));
      return true;
    }
    try {
      await _session.forRequest(scope: row.scope);
    } catch (_) {
      return false;
    } // No report request was issued.
    // Connectivity APIs indicate link type, not gateway reachability. A read-only
    // check keeps queued drafts pending on a captive portal or unreachable gateway.
    if (!row.delivered) {
      try {
        if (row.remoteId == null) {
          final engineer = await _reports.engineer(row.scope);
          if (engineer.id != row.engineerId) {
            await _store.claim(
              row,
              row.copyWith(blocked: FailureKind.conflict),
            );
            return true;
          }
        } else {
          final current = (await _reports.get(row.scope, row.remoteId!)).report;
          if (current.revision != row.revision ||
              current.status != ReportStatus.draft) {
            await _store.claim(
              row,
              row.copyWith(blocked: FailureKind.conflict),
            );
            return true;
          }
        }
      } catch (e) {
        final f = failureOf(e);
        if ([FailureKind.missing, FailureKind.forbidden].contains(f.kind)) {
          await _store.claim(row, row.copyWith(blocked: f.kind));
          return true;
        }
        return false;
      }
    }

    while (_active && _session.current?.scope == row.scope) {
      final photos = await _store.photos(row.scope, row.id);
      final step = row.remoteId == null
          ? SyncStep.create
          : row.dirty
          ? SyncStep.update
          : photos.isNotEmpty
          ? SyncStep.photo
          : row.intent == SyncIntent.submit && !row.delivered
          ? SyncStep.submit
          : null;
      if (step == null) {
        // A completed server save can retain the local copy until submit; nothing is sent twice.
        if (row.intent == SyncIntent.submit) {
          await _store.remove(row.scope, row.id);
        } else {
          await _store.put(row.copyWith(intent: SyncIntent.local));
        }
        completed.add((
          scope: row.scope,
          localId: row.id,
          intent: row.intent,
          remoteId: row.remoteId,
        ));
        return true;
      }
      final marked = row.copyWith(
        inFlight: step,
        startedAt: DateTime.now().millisecondsSinceEpoch,
      );
      if (!await _store.claim(row, marked)) return true;
      try {
        switch (step) {
          case SyncStep.create:
            final posted = await _reports.create(
              row.scope,
              row.projectId!,
              row.engineerId!,
              row.draft,
            );
            row = marked.copyWith(
              remoteId: posted.id,
              revision: posted.revision,
              dirty: false,
              inFlight: null,
              startedAt: null,
            );
            await _store.put(row);
          case SyncStep.update:
            final posted = await _reports.update(
              row.scope,
              row.remoteId!,
              row.revision!,
              row.draft,
            );
            row = marked.copyWith(
              revision: posted.revision,
              dirty: false,
              inFlight: null,
              startedAt: null,
            );
            await _store.put(row);
          case SyncStep.photo:
            final photo = photos.first;
            final receipt = await _reports.upload(
              row.scope,
              row.remoteId!,
              row.revision!,
              photo.name,
              photo.mime,
              photo.bytes,
            );
            row = marked.copyWith(
              revision: receipt.revision,
              inFlight: null,
              startedAt: null,
              uploadedAttachmentIds: [
                ...row.uploadedAttachmentIds,
                receipt.attachmentId,
              ],
            );
            await _store.confirmPhoto(row, photo.photoId);
          case SyncStep.submit:
            final posted = await _reports.submit(
              row.scope,
              row.remoteId!,
              row.revision!,
            );
            row = marked.copyWith(
              revision: posted.revision,
              delivered: true,
              inFlight: null,
              startedAt: null,
            );
            await _store.put(row);
        }
      } catch (e) {
        final f = failureOf(e);
        // These responses reject the write before it commits. Dropped/5xx responses do not prove that.
        if (f.kind == FailureKind.offline ||
            f is ApiFailure && f.status == 429) {
          await _store.put(marked.copyWith(inFlight: null, startedAt: null));
          return false;
        }
        if ([
              FailureKind.auth,
              FailureKind.forbidden,
              FailureKind.missing,
              FailureKind.conflict,
              FailureKind.invalid,
            ].contains(f.kind) &&
            (f is ApiFailure &&
                (f.status != null || f.kind == FailureKind.auth))) {
          await _store.put(
            marked.copyWith(inFlight: null, startedAt: null, blocked: f.kind),
          );
          return true;
        }
        // Leave the write-ahead checkpoint. A different transport error cannot prove a write failed.
        return _recover(marked);
      }
    }
    return false;
  }

  Future<bool> _recover(LocalDraft row) async {
    // POST create and upload have no idempotency key. Without a receipt never try them again blindly.
    if (row.inFlight == SyncStep.create || row.inFlight == SyncStep.photo) {
      await _store.put(row.copyWith(blocked: FailureKind.uncertain));
      return true;
    }
    try {
      final remote = (await _reports.get(row.scope, row.remoteId!)).report;
      if (row.inFlight == SyncStep.submit &&
          remote.status != ReportStatus.draft) {
        await _store.put(
          row.copyWith(
            revision: remote.revision,
            delivered: true,
            inFlight: null,
            startedAt: null,
          ),
        );
        return true;
      }
      if (remote.status == ReportStatus.draft &&
          remote.revision == row.revision) {
        // Revision guard makes a second update/submit safe even if the original is still running.
        await _store.put(row.copyWith(inFlight: null, startedAt: null));
        return true;
      }
      await _store.put(row.copyWith(blocked: FailureKind.conflict));
      return true;
    } catch (_) {
      return false;
    }
  }
}
