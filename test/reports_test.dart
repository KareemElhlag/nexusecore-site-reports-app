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
ResponseBody gatewayFailure(int status, String code, {bool retry = false}) =>
    ResponseBody.fromString(
      jsonEncode({
        'isSuccess': false,
        'errors': [code],
      }),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
        if (retry) 'retry-after': ['1'],
      },
    );

Object? keyFor(RequestOptions request) {
  final keys = request.headers.keys.where(
    (k) => k.toLowerCase() == 'idempotency-key',
  );
  if (keys.isEmpty) return null;
  expect(keys.single, 'Idempotency-Key');
  final key = request.headers[keys.single];
  expect(key, matches(r'^[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}$'));
  return key;
}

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
      final keys = <Object>[];
      final repo = repository((r, bytes) {
        calls.add('${r.method} ${r.path}');
        final key = keyFor(r);
        if (r.path == '$_sites/reports' || r.path.endsWith('/attachments')) {
          expect(key, isNotNull);
          keys.add(key!);
        } else {
          expect(key, isNull);
        }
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
      expect(keys.toSet(), hasLength(2));
      expect(await store.get(owner.scope, draft.id), isNull);
      expect(await store.photos(owner.scope, draft.id), isEmpty);
    },
  );

  test(
    'unreachable read leaves unclaimed; ambiguous create replays after restart',
    () async {
      var reachable = false;
      final creates = <(Object?, String)>[];
      final calls = <String>[];
      final repo = repository((r, bytes) {
        calls.add('${r.method} ${r.path}');
        if (r.path.endsWith('/me/engineer')) {
          return reachable
              ? reply({'id': _engineer, 'name': 'Engineer'})
              : reply(null, code: 503);
        }
        if (r.method == 'GET') return reply(detail('R1'));
        if (r.path.endsWith('/submit')) {
          expect(keyFor(r), isNull);
          expect(jsonDecode(utf8.decode(bytes)), {'revision': 'R1'});
          return reply(report('R2', status: 'Submitted'));
        }
        creates.add((keyFor(r), utf8.decode(bytes)));
        if (creates.length == 1) {
          // The original request committed, but its response was lost.
          throw DioException(
            requestOptions: r,
            type: DioExceptionType.receiveTimeout,
          );
        }
        return reply(report('R1'));
      });
      await store.put(draft);
      SyncQueue newQueue() =>
          SyncQueue.withCheck(store, repo, session, () async => online);
      final queue = newQueue();
      await queue.run();
      expect(creates, isEmpty);
      expect((await store.get(owner.scope, draft.id))?.inFlight, isNull);
      reachable = true;
      await queue.run();
      final pending = await store.get(owner.scope, draft.id);
      expect(pending?.inFlight, SyncStep.create);
      expect(pending?.attemptKey, creates.single.$1);
      expect(pending?.blocked, isNull);
      await expectLater(
        store.putEditable(draft.copyWith(intent: SyncIntent.local)),
        throwsA(isA<DeviceFailure>()),
      );
      await newQueue().run();
      expect(creates, [creates.first, creates.first]);
      expect(calls, [
        'GET $_sites/me/engineer',
        'GET $_sites/me/engineer',
        'POST $_sites/reports',
        'POST $_sites/reports',
        'GET $_sites/reports/$_id',
        'POST $_sites/reports/$_id/submit',
      ]);
      expect(await store.get(owner.scope, draft.id), isNull);
    },
  );

  test(
    'retry collision observes Retry-After and never changes the key',
    () async {
      var now = DateTime.utc(2026, 12, 17);
      final keys = <Object?>[];
      final repo = repository((r, _) {
        if (r.method == 'GET') {
          return reply({'id': _engineer, 'name': 'Engineer'});
        }
        keys.add(keyFor(r));
        return keys.length == 1
            ? gatewayFailure(409, 'SITE_REPORTS_IDEMPOTENCY_RETRY', retry: true)
            : reply(report('R1'));
      });
      await store.put(draft.copyWith(intent: SyncIntent.save));
      final queue = SyncQueue.withCheck(
        store,
        repo,
        session,
        () async => online,
        now: () => now,
      );
      await queue.run();
      now = now.add(const Duration(milliseconds: 999));
      await queue.run();
      expect(keys, hasLength(1));
      now = now.add(const Duration(milliseconds: 1));
      await queue.run();
      expect(keys, [keys.first, keys.first]);
      final saved = await store.get(owner.scope, draft.id);
      expect(saved?.remoteId, _id);
      expect(saved?.intent, SyncIntent.local);
      expect(saved?.attemptKey, isNull);
    },
  );

  test(
    'different-input idempotency conflict surfaces locally and does not retry',
    () async {
      var creates = 0;
      final repo = repository((r, _) {
        if (r.method == 'GET') {
          return reply({'id': _engineer, 'name': 'Engineer'});
        }
        creates++;
        expect(keyFor(r), isNotNull);
        return gatewayFailure(409, 'SITE_REPORTS_IDEMPOTENCY_KEY_CONFLICT');
      });
      await store.put(draft);
      final queue = SyncQueue.withCheck(
        store,
        repo,
        session,
        () async => online,
      );
      await queue.run();
      await queue.run();
      expect(creates, 1);
      expect(
        (await store.get(owner.scope, draft.id))?.blocked,
        FailureKind.idempotencyConflict,
      );
    },
  );

  test(
    'crash recovery replays the exact upload, records receipt, checks stale revision before submit',
    () async {
      final remote = draft.copyWith(
        remoteId: _id,
        revision: 'R1',
        intent: SyncIntent.local,
      );
      await store.addPhoto(
        remote,
        'photo-1',
        'a.jpg',
        'image/jpeg',
        Uint8List.fromList([0, 10, 255]),
      );
      await store.addPhoto(
        remote,
        'photo-2',
        'b.jpg',
        'image/jpeg',
        Uint8List.fromList([42]),
      );
      final active = remote.copyWith(intent: SyncIntent.submit);
      // Simulate an app restart after the server accepted photo-2 and returned R2.
      // Newer unrelated work has advanced the server report to R3.
      const previousKey = 'eaeaeaea-eaea-4eae-8eae-eaeaeaeaeaea';
      await store.put(
        active.copyWith(
          inFlight: SyncStep.photo,
          startedAt: 0,
          attemptKey: previousKey,
          attemptPhotoId: 'photo-2',
        ),
      );
      final calls = <String>[];
      final repo = repository((r, bytes) {
        calls.add('${r.method} ${r.path}');
        if (r.method == 'GET') return reply(detail('R3'));
        expect(r.path, '$_sites/reports/$_id/attachments');
        expect(keyFor(r), previousKey);
        final multipart = latin1.decode(bytes);
        expect(multipart, contains('name="revision"\r\n\r\nR1\r\n'));
        expect(multipart, contains('filename="b.jpg"'));
        expect(multipart, contains('content-type: image/jpeg'));
        expect(multipart, contains('\r\n\r\n*\r\n'));
        return reply({'attachmentId': _photo, 'revision': 'R2'});
      });
      final queue = SyncQueue.withCheck(
        store,
        repo,
        session,
        () async => online,
      );
      await queue.run();
      await queue.run();
      expect(calls, [
        'POST $_sites/reports/$_id/attachments',
        'GET $_sites/reports/$_id',
      ]);
      final row = await store.get(owner.scope, draft.id);
      expect(row?.blocked, FailureKind.conflict);
      expect(row?.uploadedAttachmentIds, [_photo]);
      expect(row?.revision, 'R2');
      expect(row?.inFlight, isNull);
      expect(
        (await store.photos(owner.scope, draft.id)).single.photoId,
        'photo-1',
      );
    },
  );

  test(
    'lost upload response reuses the same revision and key before advancing the next photo',
    () async {
      final remote = draft.copyWith(
        remoteId: _id,
        revision: 'R1',
        intent: SyncIntent.local,
      );
      await store.addPhoto(
        remote,
        'p1',
        'a.jpg',
        'image/jpeg',
        Uint8List.fromList([124]),
      );
      await store.addPhoto(
        remote,
        'p2',
        'b.jpg',
        'image/jpeg',
        Uint8List.fromList([42]),
      );
      await store.put(remote.copyWith(intent: SyncIntent.save));
      final keys = <Object?>[];
      var reads = 0;
      final repo = repository((r, bytes) {
        if (r.method == 'GET') return reply(detail(reads++ == 0 ? 'R1' : 'R2'));
        final body = latin1.decode(bytes);
        keys.add(keyFor(r));
        if (keys.length < 3) {
          expect(body, contains('name="revision"\r\n\r\nR1\r\n'));
          expect(body, contains('filename="a.jpg"'));
          expect(body, contains('\r\n\r\n|\r\n'));
          if (keys.length == 1) return reply(null, code: 502);
          return reply({'attachmentId': _photo, 'revision': 'R2'});
        }
        expect(body, contains('name="revision"\r\n\r\nR2\r\n'));
        expect(body, contains('filename="b.jpg"'));
        return reply({'attachmentId': _project, 'revision': 'R3'});
      });
      final queue = SyncQueue.withCheck(
        store,
        repo,
        session,
        () async => online,
      );
      await queue.run();
      expect((await store.get(owner.scope, draft.id))?.attemptKey, keys.single);
      await queue.run();
      expect(keys, hasLength(3));
      expect(keys[0], keys[1]);
      expect(keys[1], isNot(keys[2]));
      expect(reads, 2);
      final row = await store.get(owner.scope, draft.id);
      expect(row?.intent, SyncIntent.local);
      expect(row?.uploadedAttachmentIds, [_photo, _project]);
      expect(await store.photos(owner.scope, draft.id), isEmpty);
    },
  );

  test(
    'genuinely stale upload reloads but never sends a changed revision/key',
    () async {
      final remote = draft.copyWith(
        remoteId: _id,
        revision: 'R1',
        intent: SyncIntent.local,
      );
      await store.addPhoto(
        remote,
        'p1',
        'a.jpg',
        'image/jpeg',
        Uint8List.fromList([1]),
      );
      await store.put(remote.copyWith(intent: SyncIntent.submit));
      final trace = <String>[];
      final repo = repository((r, _) {
        trace.add(r.method);
        if (r.method == 'GET') {
          return reply(detail(trace.length == 1 ? 'R1' : 'R2'));
        }
        expect(r.path, '$_sites/reports/$_id/attachments');
        expect(keyFor(r), isNotNull);
        return reply(null, code: 409);
      });
      final queue = SyncQueue.withCheck(
        store,
        repo,
        session,
        () async => online,
      );
      await queue.run();
      await queue.run();
      expect(trace, ['GET', 'POST', 'GET']);
      final row = await store.get(owner.scope, draft.id);
      expect(row?.blocked, FailureKind.conflict);
      expect(row?.revision, 'R1');
      expect(row?.uploadedAttachmentIds, isEmpty);
      expect((await store.photos(owner.scope, draft.id)).single.photoId, 'p1');
    },
  );

  test(
    'repository omits the optional header when no key is supplied',
    () async {
      final repo = repository((r, _) {
        expect(keyFor(r), isNull);
        return r.path.endsWith('/attachments')
            ? reply({'attachmentId': _photo, 'revision': 'R2'})
            : reply(report('R1'));
      });
      await repo.create(owner.scope, _project, _engineer, draft.draft);
      await repo.upload(
        owner.scope,
        _id,
        'R1',
        'a.jpg',
        'image/jpeg',
        Uint8List.fromList([1]),
      );
    },
  );

  test(
    'legacy in-flight create has no receipt key and is never replayed',
    () async {
      final repo = repository(
        (r, _) => throw StateError('Unexpected ${r.method}'),
      );
      await store.put(draft.copyWith(inFlight: SyncStep.create, startedAt: 0));
      final queue = SyncQueue.withCheck(
        store,
        repo,
        session,
        () async => online,
      );
      await queue.run();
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
