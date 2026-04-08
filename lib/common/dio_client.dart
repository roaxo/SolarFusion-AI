import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:solarfusion/controllers/auth_controller.dart';

class DioClient {
  static Dio createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: "https://renewenergy.runasp.net",
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final authController = Get.find<AuthController>();
          final token = authController.token.value;

          if (token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          print("❌ FAILED URL: ${e.requestOptions.uri}");
          print("❌ STATUS: ${e.response?.statusCode}");
          print('❌ ERROR BODY: ${e.response?.data}');

          print("❌ TOKEN SENT: ${e.requestOptions.headers['Authorization']}");
          return handler.next(e);
        },
      ),
    );

    return dio;
  }
}
