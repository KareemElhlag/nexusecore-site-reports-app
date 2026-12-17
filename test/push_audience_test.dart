import 'package:flutter_test/flutter_test.dart';
import 'package:nexusecore_site_reports_app/features/auth/auth_models.dart';
import 'package:nexusecore_site_reports_app/features/push/push_audience.dart';

const origin = 'https://gateway.example';
const id = 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa';

void main() {
  final session = Session(
    accessToken: 'unused',
    expiresUtc: DateTime.utc(2027),
    gatewayOrigin: origin,
    tenantId: 'tenant-1',
    userId: 'user-1',
  );
  final grant = pushGrantFor(session, 'generation-1');
  final data = <String, dynamic>{
    'type': 'report.approved',
    'reportId': id,
    'tenantId': session.tenantId,
    'userId': session.userId,
  };

  String? filter({Map<String, dynamic>? overrides, bool dataOnly = true}) =>
      reportForPush(
        {...data, ...?overrides},
        grant,
        dataOnly: dataOnly,
        origin: origin,
      );

  test(
    'only approved and rejected data-only messages for this account pass',
    () {
      expect(filter(), id);
      expect(filter(overrides: {'type': 'report.rejected'}), id);
      expect(filter(dataOnly: false), isNull);
      expect(filter(overrides: {'tenantId': 'other-tenant'}), isNull);
      expect(filter(overrides: {'userId': 'other-user'}), isNull);
      expect(filter(overrides: {'type': 'report.submitted'}), isNull);
      expect(filter(overrides: {'reportId': '../login'}), isNull);
      expect(filter(overrides: {'reportId': 42}), isNull);
      expect(filter(overrides: {'userId': null}), isNull);
      expect(filter(overrides: {'tenantId': ''}), isNull);
      expect(reportForPush(data, null, dataOnly: true, origin: origin), isNull);
      expect(
        reportForPush(
          data,
          grant,
          dataOnly: true,
          origin: 'https://other.example',
        ),
        isNull,
      );
    },
  );

  test(
    'tap rejects signed-out, switched account, expired grant and invalid ID',
    () {
      final payload = pushTapPayload(id, grant);
      expect(reportForPushTap(payload, grant, session), id);
      expect(reportForPushTap(payload, grant, null), isNull);
      expect(reportForPushTap(payload, null, session), isNull);
      expect(
        reportForPushTap(payload, grant, session.copyWith(tenantId: 'other')),
        isNull,
      );
      expect(
        reportForPushTap(payload, grant, session.copyWith(userId: 'other')),
        isNull,
      );
      expect(
        reportForPushTap(
          payload,
          pushGrantFor(session, 'generation-2'),
          session,
        ),
        isNull,
      );
      expect(
        reportForPushTap(pushTapPayload('bad', grant), grant, session),
        isNull,
      );
    },
  );

  test('lock screen uses fixed copy without payload fields', () {
    expect(pushAlertCopy('ar'), (
      title: 'تقارير المواقع',
      body: 'تغيّرت حالة تقرير.',
    ));
    expect(pushAlertCopy('en'), (
      title: 'Site Reports',
      body: 'A report status changed.',
    ));
  });
}
