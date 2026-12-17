import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/result.dart';
part 'reports_api.g.dart';

const _base = '/api/v1/site-reports';

@RestApi()
abstract class ReportsApi {
  factory ReportsApi(Dio dio) = _ReportsApi;

  @GET('$_base/me/engineer')
  Future<GatewayEnvelope> engineer(@Extras() Map<String, dynamic> extra);

  @GET('$_base/projects')
  Future<GatewayEnvelope> projects(
    @Extras() Map<String, dynamic> extra,
    @Query('take') int take,
  );

  @GET('$_base/reports')
  Future<GatewayEnvelope> list(
    @Extras() Map<String, dynamic> extra,
    @Query('take') int take,
    @Query('skip') int skip,
    @Query('projectId') String? project,
    @Query('from') String? from,
    @Query('to') String? to,
    @Query('status') String? status,
  );

  @GET('$_base/reports/{id}')
  Future<GatewayEnvelope> get(
    @Extras() Map<String, dynamic> extra,
    @Path() String id,
  );

  @POST('$_base/reports')
  Future<GatewayEnvelope> create(
    @Extras() Map<String, dynamic> extra,
    @Header('Idempotency-Key') String? idempotencyKey,
    @Body() Map<String, dynamic> body,
  );

  @PUT('$_base/reports/{id}')
  Future<GatewayEnvelope> update(
    @Extras() Map<String, dynamic> extra,
    @Path() String id,
    @Body() Map<String, dynamic> body,
  );

  @POST('$_base/reports/{id}/submit')
  Future<GatewayEnvelope> submit(
    @Extras() Map<String, dynamic> extra,
    @Path() String id,
    @Body() Map<String, dynamic> body,
  );

  @GET('$_base/workers/search')
  Future<GatewayEnvelope> search(
    @Extras() Map<String, dynamic> extra,
    @Query('q') String q,
    @Query('take') int take,
  );

  @POST('$_base/reports/ai-draft')
  Future<GatewayEnvelope> aiDraft(
    @Extras() Map<String, dynamic> extra,
    @Body() Map<String, dynamic> body,
  );

  @MultiPart()
  @POST('$_base/reports/{id}/attachments')
  Future<GatewayEnvelope> upload(
    @Extras() Map<String, dynamic> extra,
    @Header('Idempotency-Key') String? idempotencyKey,
    @Path() String id,
    @Part(name: 'revision') String revision,
    @Part(name: 'file') MultipartFile file,
  );

  @GET('$_base/reports/{id}/attachments/{attachmentId}')
  @DioResponseType(ResponseType.bytes)
  Future<HttpResponse<List<int>>> download(
    @Extras() Map<String, dynamic> extra,
    @Path() String id,
    @Path() String attachmentId,
  );
}
