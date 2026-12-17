import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import '../../core/network/result.dart';
import '../auth/session_store.dart';
import 'models.dart';
import 'reports_api.dart';

Map<String, dynamic> scopeExtra(String scope) => {'scope': scope};

@lazySingleton
class ReportsRepository {
  ReportsRepository(SessionStore store)
    : this.withApi(ReportsApi(authenticatedDio(store)));
  ReportsRepository.withApi(this.api);
  final ReportsApi api;
  static const pageSize = 50;

  Future<NamedId> engineer(String s) async => unwrap(
    await api.engineer(scopeExtra(s)),
    (j) => NamedId.fromJson(jsonObject(j)),
  );
  Future<List<NamedId>> projects(String s) async => unwrap(
    await api.projects(scopeExtra(s), 200),
    (j) => jsonList(j, NamedId.fromJson),
  );
  Future<List<ReportRow>> list(
    String s, {
    int skip = 0,
    String? project,
    String? from,
    String? to,
    ReportStatus? status,
  }) async => unwrap(
    await api.list(
      scopeExtra(s),
      pageSize,
      skip,
      project,
      from,
      to,
      status == null ? null : writeReportStatus(status),
    ),
    (j) => jsonList(j, ReportRow.fromJson),
  );
  Future<ReportDetail> get(String s, String id) async => unwrap(
    await api.get(scopeExtra(s), id),
    (j) => ReportDetail.fromJson(jsonObject(j)),
  );
  Future<List<WorkerSelection>> workers(String s, String q) async => unwrap(
    await api.search(scopeExtra(s), q, 20),
    (j) => jsonList(j, WorkerSelection.fromJson),
  );
  Future<AiResult> ai(String s, String text) async => unwrap(
    await api.aiDraft(scopeExtra(s), {'text': text}),
    (j) => AiResult.fromJson(jsonObject(j)),
  );

  Future<ReportRow> create(
    String s,
    String projectId,
    String engineerId,
    DraftInput draft, {
    String? idempotencyKey,
  }) async => unwrap(
    await api.create(scopeExtra(s), idempotencyKey, {
      'projectId': projectId,
      'engineerId': engineerId,
      'draft': draft.wireJson(),
    }),
    _row,
  );
  Future<ReportRow> update(
    String s,
    String id,
    String revision,
    DraftInput draft,
  ) async => unwrap(
    await api.update(scopeExtra(s), id, {
      'revision': revision,
      'draft': draft.wireJson(),
    }),
    _row,
  );
  Future<ReportRow> submit(String s, String id, String revision) async =>
      unwrap(await api.submit(scopeExtra(s), id, {'revision': revision}), _row);
  Future<AttachmentReceipt> upload(
    String s,
    String id,
    String revision,
    String name,
    String mime,
    Uint8List bytes, {
    String? idempotencyKey,
  }) async => unwrap(
    await api.upload(
      scopeExtra(s),
      idempotencyKey,
      id,
      revision,
      MultipartFile.fromBytes(
        bytes,
        filename: name,
        contentType: DioMediaType.parse(mime),
      ),
    ),
    (j) => AttachmentReceipt.fromJson(jsonObject(j)),
  );
  Future<({Uint8List bytes, String? disposition})> download(
    String s,
    String id,
    String attachmentId,
  ) async {
    final response = await api.download(scopeExtra(s), id, attachmentId);
    return (
      bytes: Uint8List.fromList(response.data),
      disposition: response.response.headers.value('content-disposition'),
    );
  }
}

ReportRow _row(Object? j) => ReportRow.fromJson(jsonObject(j));
