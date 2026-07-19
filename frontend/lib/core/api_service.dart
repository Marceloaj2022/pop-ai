import 'package:dio/dio.dart';

class ApiService {
  static String tenantId = "default";
  
  // URL base para o backend FastAPI
  static const String baseUrl = "https://pop-ai-backend-986803891367.us-central1.run.app/api/v1";

  final Dio _dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  ApiService() {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // Regra 9: Adiciona o cabeçalho x-tenant-id em todas as chamadas de API
        options.headers["x-tenant-id"] = tenantId;
        return handler.next(options);
      },
      onError: (DioException e, handler) {
        print("Erro de API [${e.response?.statusCode}]: ${e.message}");
        return handler.next(e);
      },
    ));
  }

  Dio get client => _dio;
}
