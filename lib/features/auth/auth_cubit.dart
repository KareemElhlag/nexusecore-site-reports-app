import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../core/network/result.dart';
import 'auth_models.dart';
import 'session_store.dart';
part 'auth_cubit.freezed.dart';

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthInitial;
  const factory AuthState.loading() = AuthLoading;
  const factory AuthState.loaded(Session session) = AuthLoaded;
  const factory AuthState.error(Failure failure) = AuthError;
}

@lazySingleton
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._store)
    : super(
        _store.current == null
            ? const AuthState.initial()
            : AuthState.loaded(_store.current!),
      ) {
    _subscription = _store.changes.stream.listen((session) {
      emit(
        session == null ? const AuthState.initial() : AuthState.loaded(session),
      );
    });
  }
  final SessionStore _store;
  late final StreamSubscription<Session?> _subscription;
  Future<void> login(String username, String password) async {
    if (state is AuthLoading) return;
    emit(const AuthState.loading());
    if (await _store.login(username, password) case Error(:final failure)) {
      emit(AuthState.error(failure));
    }
  }

  Future<void> logout() => _store.logout();
  @override
  Future<void> close() async {
    await _subscription.cancel();
    await super.close();
  }
}
