import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../../core/network/result.dart';
import '../../core/storage/database.dart';
import 'draft_store.dart';
import 'local_draft.dart';
import 'models.dart';
import 'reports_repository.dart';
import 'sync_queue.dart';
part 'draft_cubit.freezed.dart';

@freezed
sealed class DraftState with _$DraftState {
  const factory DraftState.initial() = DraftInitial;
  const factory DraftState.loading() = DraftLoading;
  const factory DraftState.loaded(DraftView view) = DraftLoaded;
  const factory DraftState.error(Failure failure) = DraftError;
}

@freezed
abstract class DraftView with _$DraftView {
  const factory DraftView({
    required LocalDraft local,
    @Default([]) List<NamedId> projects,
    NamedId? engineer,
    @Default([]) List<StoredPhoto> photos,
    Failure? lookupFailure,
    Failure? error,
    @Default(false) bool working,
    @Default(false) bool storageError,
    @Default(0) int formEpoch,
  }) = _DraftView;
}

class DraftCubit extends Cubit<DraftState> {
  DraftCubit(
    this.scope,
    this.id,
    this.remoteId,
    this._store,
    this._repo,
    this._queue,
  ) : super(const DraftState.initial());
  final String scope, id;
  final String? remoteId;
  final DraftStore _store;
  final ReportsRepository _repo;
  final SyncQueue _queue;
  DraftView? get view => switch (state) {
    DraftLoaded(:final view) => view,
    _ => null,
  };
  Future<void> _writes = Future.value();
  StreamSubscription<List<LocalDraft>>? _subscription;
  bool _working = false;
  Stream<QueueEvent> get completions =>
      _queue.completed.stream.where((e) => e.scope == scope && e.localId == id);

  void _show(DraftView value) {
    if (!isClosed) emit(DraftState.loaded(value));
  }

  Future<void> load() async {
    emit(const DraftState.loading());
    try {
      var local = await _store.get(scope, id);
      if (local == null && remoteId != null) {
        final detail = await _repo.get(scope, remoteId!);
        if (detail.report.status != ReportStatus.draft) {
          throw const ApiFailure(FailureKind.conflict);
        }
        local = LocalDraft(
          scope: scope,
          id: id,
          draft: detail.draft,
          projectId: detail.report.projectId,
          projectName: detail.report.projectName,
          engineerId: detail.report.engineerId,
          remoteId: remoteId,
          revision: detail.report.revision,
          rejectionReason: detail.lastRejectionReason,
          uploadedAttachmentIds: detail.attachmentIds,
          updated: DateTime.now().millisecondsSinceEpoch,
        );
      }
      final projects = await _store.cachedProjects(scope);
      final engineer = await _store.cachedEngineer(scope);
      local ??= LocalDraft(
        scope: scope,
        id: id,
        draft: DraftInput(reportDate: dateOnly(DateTime.now())),
        engineerId: engineer?.id,
        updated: DateTime.now().millisecondsSinceEpoch,
      );
      if (!local.queued) {
        await _store.putEditable(local);
      }
      final photos = await _store.photos(scope, id);
      _show(
        DraftView(
          local: local,
          projects: projects,
          engineer: engineer,
          photos: photos,
        ),
      );
      if (isClosed) return;
      _subscription ??= _store
          .watch(scope)
          .listen(
            (rows) async {
              final current = view;
              if (current == null || !current.local.queued) {
                return; // Don't replace active unsaved form input.
              }
              final candidates = rows.where((r) => r.id == id);
              if (candidates.isEmpty) return;
              final row = candidates.first;
              final photos = await _store.photos(scope, id);
              final latest = view;
              if (latest != null && latest.local.queued) {
                _show(latest.copyWith(local: row, photos: photos));
              }
            },
            onError: (Object _) {
              if (view case final v?) _show(v.copyWith(storageError: true));
            },
          );
      unawaited(lookups());
      if (local.remoteId != null &&
          !local.queued &&
          !local.dirty &&
          photos.isEmpty) {
        unawaited(_refreshClean(local));
      }
    } catch (e) {
      if (!isClosed) {
        emit(
          DraftState.error(
            e is Failure || failureOf(e) is ApiFailure && remoteId != null
                ? failureOf(e)
                : const DeviceFailure(FailureKind.storage),
          ),
        );
      }
    }
  }

  Future<void> _refreshClean(LocalDraft original) async {
    try {
      final detail = await _repo.get(scope, original.remoteId!);
      final current = view;
      if (isClosed ||
          current == null ||
          current.local != original ||
          _working ||
          current.photos.isNotEmpty) {
        return;
      }
      if (detail.report.status != ReportStatus.draft) {
        emit(const DraftState.error(ApiFailure(FailureKind.conflict)));
        return;
      }
      if (detail.report.revision == original.revision) return;
      final edited = original.copyWith(
        revision: detail.report.revision,
        draft: detail.draft,
        uploadedAttachmentIds: detail.attachmentIds,
        rejectionReason: detail.lastRejectionReason,
        reviewFields: [],
        numberText: {},
      );
      _show(current.copyWith(local: edited, formEpoch: current.formEpoch + 1));
      await _persist(edited);
    } catch (_) {
      /* Preserve the cached draft if the gateway cannot be reached. */
    }
  }

  Future<void> lookups() async {
    final current = view;
    if (current == null) return;
    Failure? failure;
    var engineer = current.engineer;
    var projects = current.projects;
    try {
      engineer = await _repo.engineer(scope);
      await _store.cache(scope, 'engineer', engineer.toJson());
    } catch (e) {
      failure = failureOf(e);
      if ([FailureKind.missing, FailureKind.forbidden].contains(failure.kind)) {
        engineer = null;
        await _store.cache(scope, 'engineer', null);
      }
    }
    try {
      projects = await _repo.projects(scope);
      await _store.cache(
        scope,
        'projects',
        projects.map((p) => p.toJson()).toList(),
      );
    } catch (e) {
      failure ??= failureOf(e);
    }
    if (view case final latest?) {
      _show(
        latest.copyWith(
          engineer: engineer,
          projects: projects,
          lookupFailure: failure,
        ),
      );
      if (!latest.local.queued &&
          latest.local.remoteId == null &&
          latest.local.engineerId != engineer?.id) {
        edit((r) => r.copyWith(engineerId: engineer?.id));
      }
    }
  }

  void edit(
    LocalDraft Function(LocalDraft) transform, {
    bool resetForm = false,
  }) {
    final state = view;
    if (state == null || state.local.queued || _working) return;
    final next = transform(
      state.local,
    ).copyWith(updated: DateTime.now().millisecondsSinceEpoch);
    _show(
      state.copyWith(
        local: next,
        error: null,
        formEpoch: state.formEpoch + (resetForm ? 1 : 0),
      ),
    );
    _persist(next);
  }

  void input(DraftInput Function(DraftInput) transform) =>
      edit((r) => r.copyWith(draft: transform(r.draft), dirty: true));

  Future<bool> _persist(LocalDraft snapshot) async {
    final next = _writes.then((_) => _store.putEditable(snapshot));
    _writes = next.then<void>((_) {}, onError: (Object _) {});
    try {
      await next;
      if (view case final v? when v.storageError) {
        _show(v.copyWith(storageError: false));
      }
      return true;
    } catch (_) {
      if (view case final v?) _show(v.copyWith(storageError: true));
      return false;
    }
  }

  Future<void> suggest() async {
    final current = view;
    if (current == null || current.local.queued || _working) return;
    final text = current.local.transcript.trim();
    if (text.isEmpty || text.length > 2000) return;
    _working = true;
    _show(current.copyWith(working: true, error: null));
    try {
      final result = await _repo.ai(scope, text);
      final latest = view ?? current;
      final draft = result.draft.draftFor(latest.local.draft.reportDate);
      final next = latest.local.copyWith(
        draft: draft,
        numberText: {},
        dirty: true,
        reviewFields: ['/review', ...result.draft.reviewFields],
        aiReviewed: false,
        updated: DateTime.now().millisecondsSinceEpoch,
      );
      _show(latest.copyWith(local: next, formEpoch: latest.formEpoch + 1));
      await _persist(next);
    } catch (e) {
      _show((view ?? current).copyWith(error: failureOf(e)));
    } finally {
      _working = false;
      if (view case final latest?) _show(latest.copyWith(working: false));
    }
  }

  Future<void> pickPhoto(ImageSource source) async {
    final current = view;
    if (current == null || current.local.queued || _working) return;
    _working = true;
    _show(current.copyWith(working: true));
    try {
      final file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 2200,
        maxHeight: 2200,
        imageQuality: 82,
        requestFullMetadata: false,
      );
      if (file != null && !isClosed) await _storePhoto(file);
    } catch (e) {
      _show(
        (view ?? current).copyWith(
          error: e is Failure ? e : const DeviceFailure(FailureKind.storage),
        ),
      );
    } finally {
      _working = false;
      if (view case final latest?) _show(latest.copyWith(working: false));
    }
  }

  Future<void> _storePhoto(XFile file) async {
    final ext = file.name.split('.').last.toLowerCase();
    const types = {
      'jpg': 'image/jpeg',
      'jpeg': 'image/jpeg',
      'png': 'image/png',
      'webp': 'image/webp',
      'gif': 'image/gif',
    };
    final mime = types[ext];
    final length = await file.length();
    if (mime == null || length <= 0 || length > 10 * 1024 * 1024) {
      throw const DeviceFailure(FailureKind.invalid);
    }
    final bytes = await file.readAsBytes();
    await _writes;
    final current = view;
    if (current == null) return;
    final photo = const Uuid().v4();
    await _store.addPhoto(
      current.local,
      photo,
      'site-$photo.$ext',
      mime,
      bytes,
    );
    _show(
      (view ?? current).copyWith(
        photos: await _store.photos(scope, id),
        error: null,
      ),
    );
  }

  Future<void> removePhoto(String photoId) async {
    final current = view;
    if (current == null || current.local.queued || _working) return;
    try {
      await _store.clearEditablePhoto(scope, id, photoId);
      _show((view ?? current).copyWith(photos: await _store.photos(scope, id)));
    } catch (_) {
      _show((view ?? current).copyWith(storageError: true));
    }
  }

  Future<bool> saveOnDevice() async {
    final current = view;
    if (current == null || _working || current.local.queued) return false;
    return _persist(current.local);
  }

  Future<void> trySync() => _queue.run();

  Future<bool> queue(SyncIntent intent) async {
    final current = view;
    if (current == null ||
        current.local.queued ||
        !current.local.ready ||
        _working) {
      return false;
    }
    _working = true;
    _show(current.copyWith(working: true, error: null));
    try {
      final record = current.local.copyWith(
        intent: intent,
        updated: DateTime.now().millisecondsSinceEpoch,
        blocked: null,
      );
      final ok = await _persist(record);
      if (ok) {
        _show((view ?? current).copyWith(local: record));
        unawaited(_queue.run());
      }
      return ok;
    } finally {
      _working = false;
      if (view case final latest?) _show(latest.copyWith(working: false));
    }
  }

  Future<void> stopQueue() async {
    final current = view;
    if (current == null || !current.local.queued || _working) return;
    try {
      final exact = await _store.get(scope, id);
      if (exact == null ||
          exact.inFlight != null ||
          exact.delivered ||
          exact.blocked == FailureKind.conflict) {
        return;
      }
      final updated = exact.copyWith(intent: SyncIntent.local, blocked: null);
      if (await _store.claim(exact, updated)) {
        _show((view ?? current).copyWith(local: updated));
      }
    } catch (_) {
      _show((view ?? current).copyWith(storageError: true));
    }
  }

  Future<bool> discardLocal() async {
    final current = view;
    if (current == null ||
        _working ||
        (current.local.queued && current.local.blocked == null)) {
      return false;
    }
    try {
      await _writes;
      return await _store.remove(current.local);
    } catch (_) {
      _show((view ?? current).copyWith(storageError: true));
      return false;
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    await _writes;
    await super.close();
  }
}
