import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

class ApiService {
  final dio = Dio();

  Future<ApiResponse?> get(String url) async {
    try {
      final response = await dio.get(url);
      final apiResponse = ApiResponse(
        data: response.data,
        message: response.statusMessage ?? '',
      );
      return apiResponse;
    } catch (e, s) {
      debugPrint(e.toString());
      debugPrint(s.toString());
      return null;
    }
  }
}

class ApiResponse {
  final dynamic data;
  final String message;

  ApiResponse({required this.data, required this.message});
}
