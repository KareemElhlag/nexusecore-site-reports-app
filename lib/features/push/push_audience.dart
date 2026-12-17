import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../auth/auth_models.dart';

final _uuid = RegExp(r'^[0-9a-fA-F]{8}(?:-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$');

String _identity(String origin, String tenant, String user) =>
    sha256.convert(utf8.encode(jsonEncode([origin, tenant, user]))).toString();

// A non-secret, account-bound opt-in readable by the FCM background isolate.
// Read uncached so that a background engine sees logout/account switches.
typedef PushGrant = ({String identity, String generation});
const _grantKey = 'fcm.audience.v1';

PushGrant pushGrantFor(Session session, String generation) => (
  identity: _identity(session.gatewayOrigin, session.tenantId, session.userId),
  generation: generation,
);

bool samePushAccount(Session? a, Session? b) =>
    a != null &&
    b != null &&
    a.gatewayOrigin == b.gatewayOrigin &&
    a.tenantId == b.tenantId &&
    a.userId == b.userId;

bool pushGrantMatches(PushGrant? grant, Session? session) =>
    grant != null &&
    session != null &&
    grant == pushGrantFor(session, grant.generation);

Future<PushGrant?> readPushGrant() async {
  final raw = await SharedPreferencesAsync().getString(_grantKey);
  if (raw == null) return null;
  final data = jsonDecode(raw);
  if (data is List &&
      data.length == 2 &&
      data[0] is String &&
      data[1] is String) {
    return (identity: data[0] as String, generation: data[1] as String);
  }
  return null;
}

Future<void> writePushGrant(PushGrant grant) => SharedPreferencesAsync()
    .setString(_grantKey, jsonEncode([grant.identity, grant.generation]));

Future<void> clearPushGrant() => SharedPreferencesAsync().remove(_grantKey);

String? reportForPush(
  Map<String, dynamic> data,
  PushGrant? grant, {
  required bool dataOnly,
  required String origin,
}) {
  if (!dataOnly || grant == null) return null;
  final type = data['type'];
  final id = data['reportId'];
  final tenant = data['tenantId'];
  final user = data['userId'];
  if ((type != 'report.approved' && type != 'report.rejected') ||
      id is! String ||
      !_uuid.hasMatch(id) ||
      tenant is! String ||
      tenant.isEmpty ||
      user is! String ||
      user.isEmpty ||
      grant.identity != _identity(origin, tenant, user)) {
    return null;
  }
  return id;
}

String pushTapPayload(String id, PushGrant grant) => '${grant.generation}:$id';

String? reportForPushTap(String? payload, PushGrant? grant, Session? session) {
  if (payload == null || !pushGrantMatches(grant, session)) return null;
  final prefix = '${grant!.generation}:';
  if (!payload.startsWith(prefix)) return null;
  final id = payload.substring(prefix.length);
  return _uuid.hasMatch(id) ? id : null;
}

// Never include any value from the payload in the displayed notification.
({String title, String body}) pushAlertCopy(String language) => language == 'ar'
    ? (title: 'تقارير المواقع', body: 'تغيّرت حالة تقرير.')
    : (title: 'Site Reports', body: 'A report status changed.');
