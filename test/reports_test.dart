import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nexusecore_site_reports_app/core/network/result.dart';
import 'package:nexusecore_site_reports_app/core/storage/database.dart';
import 'package:nexusecore_site_reports_app/features/auth/auth_models.dart';
import 'package:nexusecore_site_reports_app/features/auth/session_store.dart';
import 'package:nexusecore_site_reports_app/features/reports/draft_store.dart';
import 'package:nexusecore_site_reports_app/features/reports/local_draft.dart';
import 'package:nexusecore_site_reports_app/features/reports/models.dart';
import 'package:nexusecore_site_reports_app/features/reports/reports_api.dart';
import 'package:nexusecore_site_reports_app/features/reports/reports_repository.dart';
import 'package:nexusecore_site_reports_app/features/reports/sync_queue.dart';

const _sessionScope = 'https://gateway.example';
const _sites = '/api/v1/site-reports';
const _id = 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa';
const _project = 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb';
const _engineer = 'cccccccc-cccc-4ccc-8ccc-cccccccccccc';
const _photo = 'dddddddd-dddd-4ddd-8ddd-dddddddddddd';

ResponseBody reply(Object? data, {int code = 200}) => ResponseBody.fromString(
  jsonEncode({'isSuccess': code < 400, 'data': data}),
  code,
  headers: {
    Headers.contentTypeHeader: [Headers.jsonContentType],
  },
);
Map<String, dynamic> report(String revision, {String status = 'Draft'}) => {
  'id': _id,
  'engineerId': _engineer,
  'projectId': _project,
  'projectName': 'Tower',
  'reportDate': '2026-12-17',
  'status': status,
  'manpowerCount': 10,
  'revision': revision,
};
Map<String, dynamic> detail(String revision, {String status = 'Draft'}) => {
  'report': report(revision, status: status),
  'workItems': [],
  'workers': [],
  'materials': [],
  'issues': [],
  'attachmentIds': [],
};

class StubAdapter implements HttpClientAdapter {
  StubAdapter(this.handle);
  final FutureOr<ResponseBody> Function(RequestOptions, Uint8List) handle;
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final bytes = BytesBuilder();
    await requestStream?.forEach(bytes.add);
    return handle(options, bytes.takeBytes());
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ReportsDatabase db;
  late DraftStore store;
  late SessionStore session;
  late bool online;
  late Session owner;
  late LocalDraft draft;
  ReportsRepository repository(
    FutureOr<ResponseBody> Function(RequestOptions, Uint8List) handle,
  ) => ReportsRepository.withApi(
    ReportsApi(
      Dio(BaseOptions(baseUrl: _sessionScope))
        ..httpClientAdapter = StubAdapter(handle),
    ),
  );

  setUp(() {
    db = ReportsDatabase.connect(NativeDatabase.memory());
    store = DraftStore(db);
    session = SessionStore(const FlutterSecureStorage());
    owner = Session(
      accessToken: 'unused',
      expiresUtc: DateTime.now().add(const Duration(hours: 1)),
      tenantId: 'tenant-a',
      userId: 'engineer-a',
      gatewayOrigin: _sessionScope,
    );
    session.current = owner;
    online = true;
    draft = LocalDraft(
      scope: owner.scope,
      id: 'local1',
      projectId: _project,
      engineerId: _engineer,
      intent: SyncIntent.submit,
      draft: const DraftInput(reportDate: '2026-12-17', manpowerCount: 10),
      updated: 1,
    );
  });
  tearDown(() async {
    await db.close();
    await session.changes.close();
  });

  test('AI review-only decoding preserves nulls and requires review', () {
    final ai = AiSuggestion.fromJson({
      'workItems': [
        {'title': 'صب السقف'},
      ],
      'workers': [
        {'name': 'حسام'},
      ],
      'materials': [
        {'name': 'أسمنت', 'quantity': null, 'unit': null},
      ],
      'issues': [
        {'title': 'Blocked', 'severity': null},
      ],
      'lowConfidenceFields': ['/workItems/0/title'],
    });
    final incoming = ai.draftFor('2026-12-17');
    expect(incoming.workItems.single.title, 'صب السقف');
    expect(incoming.manpowerCount, isNull);
    expect(incoming.workers.single.source, WorkerSource.manual);
    expect(
      ai.reviewFields,
      containsAll([
        '/manpowerCount',
        '/workers/0',
        '/materials/0/unit',
        '/issues/0/severity',
      ]),
    );
    expect(incoming.ready, isFalse);
  });

  test(
    'draft serializes exact enum, date, worker source and work item order',
    () {
      const draft = DraftInput(
        reportDate: '2026-12-17',
        manpowerCount: 10,
        workItems: [
          WorkInput(title: 'a', order: 5),
          WorkInput(title: 'b', order: 8),
        ],
        workers: [
          WorkerSelection(source: WorkerSource.hrEmployee, id: 'employee'),
        ],
        issues: [
          IssueInput(
            title: 'late',
            severity: Severity.high,
            status: IssueStatus.resolved,
          ),
        ],
      );
      final wire = draft.wireJson();
      expect(wire['reportDate'], '2026-12-17');
      expect(wire['workers'][0]['source'], 'HrEmployee');
      expect(wire['issues'][0]['severity'], 'High');
      expect(wire['issues'][0]['status'], 'Resolved');
      expect(wire['workItems'].map((j) => j['order']), [0, 1]);
      expect(asciiNumber('٣۴٫۲'), '34.2');
      expect(draft.ready, isTrue);
    },
  );

  test(
    'Retrofit uses exact engineer, filter, picker and AI request contracts',
    () async {
      final calls = <String>[];
      final repo = repository((r, bytes) {
        calls.add('${r.method} ${r.path}');
        expect(r.extra['scope'], owner.scope);
        return switch (r.path) {
          '$_sites/me/engineer' => reply({
            'id': _engineer,
            'name': 'Engineer',
            'userId': 'master-user',
          }),
          '$_sites/reports' => (() {
            expect(r.queryParameters, containsPair('projectId', _project));
            expect(r.queryParameters, containsPair('from', '2026-12-01'));
            expect(r.queryParameters, containsPair('status', 'Submitted'));
            return reply([report('R1', status: 'Submitted')]);
          })(),
          '$_sites/workers/search' => reply([
            {
              'id': 'local-id',
              'name': 'A',
              'trade': 'Carpenter',
              'source': 'Local',
            },
            {
              'id': 'hr-id',
              'name': 'B',
              'trade': 'Plumber',
              'source': 'HrEmployee',
            },
          ]),
          '$_sites/reports/ai-draft' => (() {
            expect(jsonDecode(utf8.decode(bytes)), {'text': 'النص فقط'});
            return reply(null, code: 402);
          })(),
          _ => throw StateError('Unexpected request'),
        };
      });
      expect((await repo.engineer(owner.scope)).id, _engineer);
      expect(
        (await repo.list(
          owner.scope,
          project: _project,
          from: '2026-12-01',
          status: ReportStatus.submitted,
        )).single.status,
        ReportStatus.submitted,
      );
      expect((await repo.workers(owner.scope, 'a')).map((w) => w.source), [
        WorkerSource.local,
        WorkerSource.hrEmployee,
      ]);
      expect(
        await attempt(() => repo.ai(owner.scope, 'النص فقط')),
        isA<Error<AiResult>>().having(
          (e) => e.failure.kind,
          'kind',
          FailureKind.credits,
        ),
      );
      expect(calls, hasLength(4));
    },
  );

  test(
    'offline exposes full persisted draft, reconnect uses returned revisions and deletes only after submit',
    () async {
      online = false;
      await store.addPhoto(
        draft.copyWith(transcript: 'عمل اليوم'),
        'p1',
        'photo.jpg',
        'image/jpeg',
        Uint8List.fromList([1, 2, 3]),
      );
      final calls = <String>[];
      final repo = repository((r, bytes) {
        calls.add('${r.method} ${r.path}');
        if (r.path.endsWith('/me/engineer')) {
          return reply({'id': _engineer, 'name': 'Engineer'});
        }
        if (r.path.endsWith('/attachments')) {
          final body = latin1.decode(bytes);
          expect(body, contains('name="revision"'));
          expect(body, contains('R1'));
          expect(body, contains('name="file"; filename="photo.jpg"'));
          expect(body, contains('content-type: image/jpeg'));
          return reply({'attachmentId': _photo, 'revision': 'R2'});
        }
        final body = jsonDecode(utf8.decode(bytes));
        if (r.path.endsWith('/submit')) {
          expect(body, {'revision': 'R2'});
          return reply(report('R3', status: 'Submitted'));
        }
        expect(body['projectId'], _project);
        expect(body['engineerId'], _engineer);
        expect(body['draft']['manpowerCount'], 10);
        expect(body['draft']['transcript'], isNull);
        return reply(report('R1'));
      });
      final queue = SyncQueue.withCheck(
        store,
        repo,
        session,
        () async => online,
      );
      await queue.run();
      expect(calls, isEmpty);
      expect((await store.get(owner.scope, draft.id))?.transcript, 'عمل اليوم');
      expect((await store.photos(owner.scope, draft.id)).single.bytes, [
        1,
        2,
        3,
      ]);
      online = true;
      await queue.run();
      expect(calls, [
        'GET $_sites/me/engineer',
        'POST $_sites/reports',
        'POST $_sites/reports/$_id/attachments',
        'POST $_sites/reports/$_id/submit',
      ]);
      expect(await store.get(owner.scope, draft.id), isNull);
      expect(await store.photos(owner.scope, draft.id), isEmpty);
    },
  );

  test(
    'gateway unreachable during read keeps request pending; ambiguous create is never repeated',
    () async {
      var reachable = false;
      var creates = 0;
      final repo = repository((r, bytes) {
        if (r.path.endsWith('/me/engineer')) {
          return reachable
              ? reply({'id': _engineer, 'name': 'Engineer'})
              : reply(null, code: 503);
        }
        creates++;
        return reply(null, code: 502);
      });
      await store.put(draft);
      final queue = SyncQueue.withCheck(
        store,
        repo,
        session,
        () async => online,
      );
      await queue.run();
      expect(creates, 0);
      expect((await store.get(owner.scope, draft.id))?.blocked, isNull);
      reachable = true;
      await queue.run();
      await queue.run();
      expect(creates, 1);
      expect(
        (await store.get(owner.scope, draft.id))?.blocked,
        FailureKind.uncertain,
      );
    },
  );

  test(
    'scope and stale revision prevent cross-account writes and overwrite',
    () async {
      await store.put(
        draft.copyWith(remoteId: _id, revision: 'R1', dirty: true),
      );
      final repo = repository((r, _) {
        expect(r.method, 'GET');
        return reply(detail('R2'));
      });
      final queue = SyncQueue.withCheck(
        store,
        repo,
        session,
        () async => online,
      );
      session.current = owner.copyWith(userId: 'engineer-b');
      await queue.run();
      expect(await store.list(session.current!.scope), isEmpty);
      expect((await store.get(owner.scope, draft.id))?.blocked, isNull);
      session.current = owner;
      await queue.run();
      expect(
        (await store.get(owner.scope, draft.id))?.blocked,
        FailureKind.conflict,
      );
    },
  );

  test(
    'restart reconciles a committed submit without submitting twice',
    () async {
      await store.put(
        draft.copyWith(
          remoteId: _id,
          revision: 'R1',
          inFlight: SyncStep.submit,
          startedAt: 0,
        ),
      );
      final repo = repository((r, _) {
        expect(r.method, 'GET');
        return reply(detail('R2', status: 'Submitted'));
      });
      final queue = SyncQueue.withCheck(
        store,
        repo,
        session,
        () async => online,
      );
      await queue.run();
      expect((await store.get(owner.scope, draft.id))?.delivered, isTrue);
      await queue.run();
      expect(await store.get(owner.scope, draft.id), isNull);
    },
  );
}
