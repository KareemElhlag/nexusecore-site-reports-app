import 'package:dio/browser.dart';
import 'package:dio/dio.dart';

void enableBrowserCookies(Dio dio) {
  dio.httpClientAdapter = BrowserHttpClientAdapter(withCredentials: true);
}
