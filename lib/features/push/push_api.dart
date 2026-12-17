import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/result.dart';
part 'push_api.g.dart';

// Proposed M6 contract. Disabled unless ENABLE_FCM is set.
@RestApi()
abstract class PushApi {
  factory PushApi(Dio dio) = _PushApi;
  @PUT('/api/v1/site-reports/devices/{installationId}')
  Future<GatewayEnvelope> register(
    @Extras() Map<String, dynamic> extra,
    @Path() String installationId,
    @Body() Map<String, dynamic> body,
  );
  @DELETE('/api/v1/site-reports/devices/{installationId}')
  Future<void> deregister(
    @Extras() Map<String, dynamic> extra,
    @Path() String installationId,
  );
}
