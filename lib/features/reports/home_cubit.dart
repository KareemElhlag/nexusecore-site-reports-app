import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/network/result.dart';
import 'draft_store.dart';
import 'local_draft.dart';
import 'models.dart';
import 'reports_repository.dart';
import 'sync_queue.dart';
part 'home_cubit.freezed.dart';

@freezed
sealed class HomeState with _$HomeState {
  const factory HomeState.initial() = HomeInitial;
  const factory HomeState.loading() = HomeLoading;
  const factory HomeState.loaded(HomeView view) = HomeLoaded;
  const factory HomeState.error(Failure failure) = HomeError;
}

@freezed
abstract class HomeView with _$HomeView {
  const factory HomeView({
    @Default([]) List<LocalDraft> local,
    @Default([]) List<ReportRow> reports,
    @Default([]) List<NamedId> projects,
    NamedId? engineer,
    ReportStatus? status,
    String? project,
    String? from,
    String? to,
    Failure? failure,
    @Default(false) bool storageError,
    @Default(false) bool loading,
    @Default(false) bool more,
  }) = _HomeView;
}

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._scope, this._repo, this._store, this._queue)
    : super(const HomeState.initial());
  final String _scope;
  final ReportsRepository _repo;
  final DraftStore _store;
  final SyncQueue _queue;
  HomeView _view = const HomeView();
  StreamSubscription<List<LocalDraft>>? _watch;
  StreamSubscription<QueueEvent>? _synced;
  int _attempt = 0;

  void _show(HomeView value) {
    if (!isClosed) {
      _view = value;
      emit(HomeState.loaded(value));
    }
  }

  Future<void> start() async {
    emit(const HomeState.loading());
    _watch = _store
        .watch(_scope)
        .listen(
          (rows) => _show(_view.copyWith(local: rows)),
          onError: (Object _) => _show(_view.copyWith(storageError: true)),
        );
    _synced = _queue.completed.stream
        .where((e) => e.scope == _scope)
        .listen((_) => unawaited(refresh()));
    try {
      final projects = await _store.cachedProjects(_scope);
      final engineer = await _store.cachedEngineer(_scope);
      _show(_view.copyWith(projects: projects, engineer: engineer));
    } catch (_) {
      _show(_view.copyWith(storageError: true));
    }
    await refresh();
    if (!isClosed) unawaited(_lookups());
  }

  Future<void> _lookups() async {
    try {
      final engineer = await _repo.engineer(_scope);
      await _store.cache(_scope, 'engineer', engineer.toJson());
      _show(
        _view.copyWith(
          engineer: engineer,
          reports: _view.reports
              .where((r) => r.engineerId == engineer.id)
              .toList(),
        ),
      );
    } catch (_) {}
    try {
      final projects = await _repo.projects(_scope);
      await _store.cache(
        _scope,
        'projects',
        projects.map((p) => p.toJson()).toList(),
      );
      _show(_view.copyWith(projects: projects));
    } catch (_) {}
  }

  Future<void> filter({
    ReportStatus? status,
    String? project,
    String? from,
    String? to,
  }) async {
    _show(
      _view.copyWith(
        status: status,
        project: project,
        from: from,
        to: to,
        reports: [],
        more: false,
      ),
    );
    await refresh();
  }

  Future<void> refresh({bool append = false}) async {
    if (append && (_view.loading || !_view.more)) return;
    final attempt = ++_attempt;
    final view = _view;
    _show(view.copyWith(loading: true, failure: null));
    try {
      final rows = await _repo.list(
        _scope,
        skip: append ? _skip : 0,
        status: view.status,
        project: view.project,
        from: view.from,
        to: view.to,
      );
      if (attempt != _attempt || isClosed) return;
      _skip = (append ? _skip : 0) + rows.length;
      final owner = _view.engineer?.id;
      final unique = <String, ReportRow>{
        if (append)
          for (final r in _view.reports) r.id: r,
        for (final r in rows)
          if (owner == null || owner == r.engineerId) r.id: r,
      };
      _show(
        _view.copyWith(
          reports: unique.values.toList(),
          more: rows.length == ReportsRepository.pageSize,
          loading: false,
        ),
      );
    } catch (e) {
      if (attempt == _attempt) {
        _show(_view.copyWith(loading: false, failure: failureOf(e)));
      }
    }
  }

  int _skip = 0;
  @override
  Future<void> close() async {
    await _watch?.cancel();
    await _synced?.cancel();
    await super.close();
  }
}
