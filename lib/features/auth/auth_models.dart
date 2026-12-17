import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_models.freezed.dart';
part 'auth_models.g.dart';

@freezed
abstract class LoginInput with _$LoginInput {
  const factory LoginInput({
    required String username,
    required String password,
    @Default(true) bool rememberMe,
  }) = _LoginInput;
  factory LoginInput.fromJson(Map<String, dynamic> json) =>
      _$LoginInputFromJson(json);
}

@freezed
abstract class Session with _$Session {
  const Session._();
  const factory Session({
    required String accessToken,
    String? refreshToken,
    required DateTime expiresUtc,
    required String tenantId,
    required String userId,
    required String gatewayOrigin,
  }) = _Session;
  factory Session.fromJson(Map<String, dynamic> json) =>
      _$SessionFromJson(json);

  // Used only to partition local storage. Authorization is enforced by the gateway.
  String get scope => sha256
      .convert(
        utf8.encode(
          jsonEncode([
            gatewayOrigin,
            tenantId.toLowerCase(),
            userId.toLowerCase(),
          ]),
        ),
      )
      .toString();
  bool get expiresSoon => expiresUtc.isBefore(
    DateTime.now().toUtc().add(const Duration(seconds: 45)),
  );
}

String tokenSubject(String token) {
  final payload = token.split('.')[1];
  final data =
      jsonDecode(utf8.decode(base64Url.decode(base64Url.normalize(payload))))
          as Map;
  final subject =
      data['sub'] ??
      data['http://schemas.xmlsoap.org/ws/2005/05/identity/claims/nameidentifier'];
  if (subject is! String || subject.trim().isEmpty) {
    throw const FormatException('Missing subject');
  }
  return subject;
}
