// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginInput _$LoginInputFromJson(Map<String, dynamic> json) => _LoginInput(
  username: json['username'] as String,
  password: json['password'] as String,
  rememberMe: json['rememberMe'] as bool? ?? true,
);

Map<String, dynamic> _$LoginInputToJson(_LoginInput instance) =>
    <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
      'rememberMe': instance.rememberMe,
    };

_Session _$SessionFromJson(Map<String, dynamic> json) => _Session(
  accessToken: json['accessToken'] as String,
  refreshToken: json['refreshToken'] as String?,
  expiresUtc: DateTime.parse(json['expiresUtc'] as String),
  tenantId: json['tenantId'] as String,
  userId: json['userId'] as String,
  gatewayOrigin: json['gatewayOrigin'] as String,
);

Map<String, dynamic> _$SessionToJson(_Session instance) => <String, dynamic>{
  'accessToken': instance.accessToken,
  'refreshToken': instance.refreshToken,
  'expiresUtc': instance.expiresUtc.toIso8601String(),
  'tenantId': instance.tenantId,
  'userId': instance.userId,
  'gatewayOrigin': instance.gatewayOrigin,
};
