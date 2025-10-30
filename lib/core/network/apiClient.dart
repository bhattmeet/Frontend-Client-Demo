import 'package:dio/dio.dart' as dio;
import 'package:dishdiscover/application/AppPages.dart';
import 'package:dishdiscover/config/enviornment/env.dart';
import 'package:dishdiscover/core/network/apiEndPoints.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/appConstants.dart';
import '../utils/storageService.dart';

class ApiClient {
  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;
  final StorageService _storageService = Get.find<StorageService>();

  late final dio.Dio dioClient;

  // List of endpoints that don't require authentication
  final List<String> _publicEndpoints = [
    ApiEndPoints.login,
    ApiEndPoints.signUp,
  ];

  ApiClient._internal() {
    dioClient = dio.Dio(
      dio.BaseOptions(
        baseUrl: Env.apiUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ),
    );

    // Add token Interceptor with refresh logic
    dioClient.interceptors.add(
      dio.InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Check if the endpoint requires authentication
          bool requiresAuth = !_publicEndpoints.any((endpoint) =>
              options.path.contains(endpoint));

          if (requiresAuth) {
            final token = _storageService.getString(AppConstants.apiTokenKey);
            if (token != null && token.isNotEmpty) {
              options.headers["Authorization"] = "Bearer $token";
            }
          }

          return handler.next(options);
        },
        onError: (e, handler) async {
          if (e.response?.statusCode == 401) {
            Get.snackbar(
              'Token Refresh',
              'Refreshing access token...',
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.blue,
              colorText: Colors.white,
              duration: const Duration(seconds: 2),
            );
            final refreshToken = _storageService.getString(AppConstants.refreshTokenKey);
            if (refreshToken != null && refreshToken.isNotEmpty) {
              try {
                final refreshDio = dio.Dio();
                final response = await refreshDio.post(
                  '${Env.apiUrl}+${ApiEndPoints.refreshToken}',
                  data: {'refreshToken': refreshToken},
                  options: dio.Options(headers: {
                    "Content-Type": "application/json",
                    "Accept": "application/json",
                  }),
                );

                final newApiToken = response.data['apiToken'];
                final newRefreshToken = response.data['refreshToken'];

                await _storageService.saveString(AppConstants.apiTokenKey, newApiToken);
                await _storageService.saveString(AppConstants.refreshTokenKey, newRefreshToken);

                final clonedRequest = e.requestOptions;
                clonedRequest.headers["Authorization"] = "Bearer $newApiToken";

                final retryResponse = await dioClient.fetch(clonedRequest);
                return handler.resolve(retryResponse);
              } catch (refreshError) {
                Get.snackbar(
                  'Session Expired',
                  'Please log in again.',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                  duration: const Duration(seconds: 2),
                );
                await _storageService.clearAll();
                Get.offAllNamed(AppPages.LOGIN);
                return handler.reject(e);
              }
            } else {
              await _storageService.clearAll();
              Get.offAllNamed(AppPages.LOGIN);
              return handler.reject(e);
            }
          }
          return handler.next(e);
        },
      ),
    );

    // Add logging interceptor
    dioClient.interceptors.add(dio.LogInterceptor(
      request: true,
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      logPrint: (log) => debugPrint(log.toString()),
    ));
  }

  // POST API Call
  Future<dio.Response> post(String endPoint, {Object? body}) async {
    try {
      debugPrint("🔵 [API CALL] - POST ${dioClient.options.baseUrl}$endPoint");

      if (body is dio.FormData) {
        debugPrint("📤 Request Body: FormData with fields: ${body.fields}");
      } else {
        debugPrint("📤 Request Body: ${body != null ? (body is Map ? body : body.toString()) : "No Body"}");
      }

      // Convert to JSON if the object has a "toJson" method, but skip for FormData
      var requestBody = body;
      if (body != null && body is! dio.FormData) {
        requestBody = body is Map
            ? body
            : (body as dynamic).toJson != null
                ? (body as dynamic).toJson()
                : body;
      }

      final response = await dioClient.post(
        endPoint,
        data: requestBody,
      );

      debugPrint("🟢 [API RESPONSE] - ${response.statusCode}");
      debugPrint("📥 Response Data: ${response.data}");

      return response;
    } on dio.DioException catch (e) {
      debugPrint("🔴 [API ERROR] - ${e.response?.statusCode}");
      debugPrint("⚠️ Error Message: ${e.message}");
      debugPrint("📩 Response Data: ${e.response?.data}");

      if (e.response != null) {
        return e.response!;
      } else {
        rethrow; // in case there's no server response at all
      }
    } catch (e) {
      debugPrint("🚨 Unexpected Error: $e");
      rethrow;
    }
  }

  Future<dio.Response> get(
      String endPoint, {
        Map<String, dynamic>? queryParameters, // optional
      }) async {
    try {
      debugPrint("🔵 [API CALL] - GET ${dioClient.options.baseUrl}$endPoint");
      if (queryParameters != null && queryParameters.isNotEmpty) {
        debugPrint("📤 Query Params: $queryParameters");
      }

      final response = await dioClient.get(
        endPoint,
        queryParameters: queryParameters, // inject here
      );

      debugPrint("🟢 [API RESPONSE] - ${response.statusCode}");
      debugPrint("📥 Response Data: ${response.data}");

      return response;
    } on dio.DioException catch (e) {
      debugPrint("🔴 [API ERROR] - ${e.response?.statusCode}");
      debugPrint("⚠️ Error Message: ${e.message}");
      debugPrint("📩 Response Data: ${e.response?.data}");

      if (e.response != null) {
        return e.response!;
      } else {
        rethrow;
      }
    } catch (e) {
      debugPrint("🚨 Unexpected Error: $e");
      rethrow;
    }
  }

  Future<dio.Response> put(String endPoint, {Object? body}) async {
    try {
      debugPrint("🔵 [API CALL] - PUT ${dioClient.options.baseUrl}$endPoint");
      debugPrint(
          "📤 Request Body: ${body != null ? (body is Map ? body : body.toString()) : "No Body"}");

      var requestBody;
      if (body != null) {
        requestBody = body is Map
            ? body
            : (body as dynamic).toJson != null
                ? (body as dynamic).toJson()
                : body;
      }

      final response = await dioClient.put(
        endPoint,
        data: requestBody,
      );

      debugPrint("🟢 [API RESPONSE] - ${response.statusCode}");
      debugPrint("📥 Response Data: ${response.data}");

      return response;
    } on dio.DioException catch (e) {
      debugPrint("🔴 [API ERROR] - ${e.response?.statusCode}");
      debugPrint("⚠️ Error Message: ${e.message}");
      debugPrint("📩 Response Data: ${e.response?.data}");

      if (e.response != null) {
        return e.response!;
      } else {
        rethrow; // in case there's no server response at all
      }
    } catch (e) {
      debugPrint("🚨 Unexpected Error: $e");
      rethrow;
    }
  }

  Future<dio.Response> delete(String endPoint, {Object? body}) async {
    try {
      debugPrint("🔵 [API CALL] - DELETE ${dioClient.options.baseUrl}$endPoint");
      debugPrint(
          "📤 Request Body: ${body != null ? (body is Map ? body : body.toString()) : "No Body"}");

      final response = await dioClient.delete(
        endPoint,
        data: body,
      );

      debugPrint("🟢 [API RESPONSE] - ${response.statusCode}");
      debugPrint("📥 Response Data: ${response.data}");

      return response;
    } on dio.DioException catch (e) {
      debugPrint("🔴 [API ERROR] - ${e.response?.statusCode}");
      debugPrint("⚠️ Error Message: ${e.message}");
      debugPrint("📩 Response Data: ${e.response?.data}");

      if (e.response != null) {
        return e.response!;
      } else {
        rethrow; // in case there's no server response at all
      }
    } catch (e) {
      debugPrint("🚨 Unexpected Error: $e");
      rethrow;
    }
  }
}
