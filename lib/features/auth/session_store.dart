import 'dart:async';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import '../../core/network/config.dart';
import '../../core/network/result.dart';
import '../push/push_audience.dart';
import 'auth_api.dart';
import 'auth_models.dart';
import 'auth_web_stub.dart' if (dart.library.js_interop) 'auth_web.dart';

@lazySingleton
class SessionStore {
  SessionStore(this._storage) {
    final dio = newGatewayDio();
    if (kIsWeb) {
      enableBrowserCookies(dio);
    } else {
      dio.options.headers['X-Client-Type'] = 'mobile';
    }
    _api = AuthApi(dio);
  }
  static final _key = 'session.${Uri.encodeComponent(gateway)}';
  final FlutterSecureStorage _storage;
  late final AuthApi _api;
  final changes = StreamController<Session?>.broadcast();
  Session? current;
  Future<Session>? _refreshing;
  bool _signingOut = false;

  Future<void> restore() async {
    try {
      final raw = await _storage.read(key: _key);
      if (raw == null) return;
      final saved = Session.fromJson(jsonObject(jsonDecode(raw)));
      if (saved.gatewayOrigin == gateway &&
          tokenSubject(saved.accessToken) == saved.userId) {
        current = saved;
      }
    } catch (_) {
      // An unavailable or malformed keychain record is never used as a session.
    }
  }

  Future<void> _set(Session value) async {
    if (mobilePushAvailable && !samePushAccount(current, value)) {
      await clearPushGrant();
    }
    await _storage.write(key: _key, value: jsonEncode(value.toJson()));
    current = value;
    changes.add(value);
  }

  Future<Result<Session>> login(String username, String password) => attempt(
    () async {
      final data = unwrap(
        await _api.login(LoginInput(username: username, password: password)),
        jsonObject,
      );
      if (data['requiresDemoVerification'] == true) {
        throw const ApiFailure(FailureKind.demo);
      }
      final token = data['accessToken'] as String;
      final tenant = data['tenantId'] as String;
      if (tenant.isEmpty || tenant == '00000000-0000-0000-0000-000000000000') {
        throw const ApiFailure(FailureKind.forbidden);
      }
      final session = Session(
        accessToken: token,
        refreshToken: data['refreshToken'] as String?,
        expiresUtc: DateTime.parse(data['expiresUtc'] as String).toUtc(),
        tenantId: tenant,
        userId: tokenSubject(token),
        gatewayOrigin: gateway,
      );
      await _set(session);
      return session;
    },
  );

  Future<Session> forRequest({required String scope, bool force = false}) {
    final session = current;
    if (_signingOut || session == null || session.scope != scope) {
      return Future.error(const ApiFailure(FailureKind.auth));
    }
    if (!force && !session.expiresSoon) return Future.value(session);
    return _refreshing ??= _refresh(
      session,
    ).whenComplete(() => _refreshing = null);
  }

  Future<Session> _refresh(Session previous) async {
    try {
      final data = unwrap(
        await _api.refresh({'refreshToken': ?previous.refreshToken}),
        jsonObject,
      );
      final token = data['accessToken'] as String;
      if (tokenSubject(token) != previous.userId ||
          current?.scope != previous.scope) {
        throw const ApiFailure(FailureKind.auth);
      }
      final next = previous.copyWith(
        accessToken: token,
        refreshToken: data['refreshToken'] as String?,
        expiresUtc: DateTime.parse(data['expiresUtc'] as String).toUtc(),
      );
      await _set(next);
      return next;
    } catch (e) {
      final failure = failureOf(e);
      if (failure.kind == FailureKind.auth &&
          !_signingOut &&
          current?.scope == previous.scope) {
        await _clear();
      }
      throw failure;
    }
  }

  Future<void> logout() async {
    _signingOut = true;
    try {
      if (_refreshing case final pending?) {
        try {
          await pending;
        } catch (_) {}
      }
      final token = current?.refreshToken;
      await _clear();
      if (token != null || kIsWeb) {
        // Logout is local even if the device is offline. Native tokens are never retained on disk.
        unawaited(
          _api
              .revoke({'refreshToken': ?token})
              .then<void>((_) {}, onError: (Object _) {}),
        );
      }
    } finally {
      _signingOut = false;
    }
  }

  Future<void> _clear() async {
    current = null;
    changes.add(null);
    try {
      if (mobilePushAvailable) await clearPushGrant();
    } finally {
      await _storage.delete(key: _key);
    }
  }
}

Dio authenticatedDio(SessionStore store) {
  final dio = newGatewayDio();
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (request, handler) async {
        // Never forward tokens to an override URL or follow a redirect.
        if (request.uri.origin != Uri.parse(gateway).origin) {
          handler.reject(
            DioException(
              requestOptions: request,
              error: const ApiFailure(FailureKind.forbidden),
            ),
          );
          return;
        }
        try {
          final scope = request.extra['scope'] as String;
          final session = await store.forRequest(scope: scope);
          request.headers['Authorization'] = 'Bearer ${session.accessToken}';
          request.headers['X-Tenant-Id'] = session.tenantId;
          handler.next(request);
        } catch (e) {
          handler.reject(
            DioException(requestOptions: request, error: failureOf(e)),
          );
        }
      },
      onError: (error, handler) async {
        // Do not replay a mutation automatically (especially multipart or wallet-bearing AI).
        // Enable the caller's next explicit attempt to use the rotated access token.
        if (error.response?.statusCode == 401) {
          try {
            await store.forRequest(
              scope: error.requestOptions.extra['scope'] as String,
              force: true,
            );
          } catch (_) {}
        }
        handler.next(error);
      },
    ),
  );
  return dio;
}
