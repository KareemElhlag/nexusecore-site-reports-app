import 'package:dio/dio.dart';

sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  const Success(this.value);
  final T value;
}

final class Error<T> extends Result<T> {
  const Error(this.failure);
  final Failure failure;
}

enum FailureKind {
  offline,
  uncertain,
  auth,
  forbidden,
  missing,
  conflict,
  idempotencyConflict,
  invalid,
  credits,
  service,
  storage,
  demo,
}

sealed class Failure implements Exception {
  const Failure(this.kind);
  final FailureKind kind;
}

final class ApiFailure extends Failure {
  const ApiFailure(super.kind, {this.status, this.code, this.retryAfter});
  final int? status;
  final String? code;
  final Duration? retryAfter;
}

final class DeviceFailure extends Failure {
  const DeviceFailure(super.kind);
}

Failure failureOf(Object error) {
  if (error is Failure) return error;
  if (error is DioException) {
    if (error.error case final Failure failure) return failure;
    final status = error.response?.statusCode;
    final kind = switch (status) {
      400 || 413 || 415 || 422 => FailureKind.invalid,
      401 => FailureKind.auth,
      402 => FailureKind.credits,
      403 => FailureKind.forbidden,
      404 => FailureKind.missing,
      409 => FailureKind.conflict,
      423 => FailureKind.auth,
      429 => FailureKind.service,
      null when error.type == DioExceptionType.connectionTimeout =>
        FailureKind.offline,
      null => FailureKind.uncertain,
      _ => FailureKind.service,
    };
    final data = error.response?.data;
    final errors = data is Map ? data['errors'] : null;
    final code = errors is List && errors.isNotEmpty && errors.first is String
        ? errors.first as String
        : null;
    final seconds = int.tryParse(
      error.response?.headers.value('retry-after') ?? '',
    );
    return ApiFailure(
      kind,
      status: status,
      code: code,
      retryAfter: seconds != null && seconds > 0
          ? Duration(seconds: seconds)
          : null,
    );
  }
  return const ApiFailure(FailureKind.service);
}

Future<Result<T>> attempt<T>(Future<T> Function() action) async {
  try {
    return Success(await action());
  } catch (e) {
    return Error(failureOf(e));
  }
}

typedef Json = Map<String, dynamic>;

final class GatewayEnvelope {
  const GatewayEnvelope(this.isSuccess, this.data);
  final bool isSuccess;
  final Object? data;
  factory GatewayEnvelope.fromJson(Map<String, dynamic> json) =>
      GatewayEnvelope(json['isSuccess'] == true, json['data']);
}

T unwrap<T>(GatewayEnvelope envelope, T Function(Object?) read) {
  if (!envelope.isSuccess) throw const ApiFailure(FailureKind.invalid);
  return read(envelope.data);
}

Json jsonObject(Object? value) => Map<String, dynamic>.from(value as Map);
List<T> jsonList<T>(Object? value, T Function(Json) read) => (value as List)
    .map((item) => read(jsonObject(item)))
    .toList(growable: false);
