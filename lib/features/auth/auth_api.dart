import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../core/network/result.dart';
import 'auth_models.dart';

part 'auth_api.g.dart';

@RestApi()
abstract class AuthApi {
  factory AuthApi(Dio dio) = _AuthApi;

  @POST('/api/v1/auth/login')
  Future<GatewayEnvelope> login(@Body() LoginInput body);

  @POST('/api/v1/auth/refresh')
  Future<GatewayEnvelope> refresh(@Body() Map<String, dynamic> body);

  @POST('/api/v1/auth/revoke')
  Future<GatewayEnvelope> revoke(@Body() Map<String, dynamic> body);
}
