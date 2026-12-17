import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

const _configured = String.fromEnvironment('API_BASE_URL');
const fcmEnabled = bool.fromEnvironment('ENABLE_FCM');
const gatewayDevelopment = bool.fromEnvironment('ALLOW_DEV_HTTP');

bool get mobilePushAvailable =>
    fcmEnabled &&
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

String get gateway {
  if (_configured == '/' && kIsWeb) return Uri.base.origin;
  if (_configured.isNotEmpty) {
    return _configured.replaceFirst(RegExp(r'/+$'), '');
  }
  return !kIsWeb && defaultTargetPlatform == TargetPlatform.android
      ? 'http://10.0.2.2:7000'
      : 'http://localhost:7000';
}

Dio newGatewayDio() {
  final uri = Uri.parse(gateway);
  final loopback = [
    'localhost',
    '127.0.0.1',
    '10.0.2.2',
    '::1',
  ].contains(uri.host);
  if (uri.host.isEmpty ||
      uri.userInfo.isNotEmpty ||
      uri.hasQuery ||
      uri.hasFragment ||
      (uri.path.isNotEmpty && uri.path != '/') ||
      (uri.scheme != 'https' &&
          !(uri.scheme == 'http' &&
              (loopback || (gatewayDevelopment && kDebugMode))))) {
    throw StateError(
      'API_BASE_URL must be an HTTPS gateway origin (HTTP only for local development).',
    );
  }
  return Dio(
    BaseOptions(
      baseUrl: gateway,
      connectTimeout: const Duration(seconds: 8),
      receiveTimeout: const Duration(seconds: 40),
      sendTimeout: const Duration(seconds: 50),
      followRedirects: false,
      headers: {'Accept': 'application/json'},
    ),
  );
}
