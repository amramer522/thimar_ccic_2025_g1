import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

import 'helper_methods.dart';

class DioHelper {
  static const _baseUrl = 'https://thimar.amr.aait-d.com/api/';

  static final _dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      headers: {
        'Accept-Language': navigatorKey.currentContext!.locale.languageCode,
      },
    ),
  );

  static Future<AppResponse> getData(String path) async {
    try {
      final response = await _dio.get(path);
      if (response.statusCode == 200) {
        return AppResponse(isSuccess: true, data: response.data);
      } else {
        return AppResponse(isSuccess: false);
      }
    } on DioException catch (ex) {
      return AppResponse(isSuccess: false, exception: ex);
    }
  }

  static Future<AppResponse> sendData(String path, {Map<String, dynamic>? data}) async {
    try {
      final response = await _dio.post(path,data: data);
      if (response.statusCode == 200) {
        return AppResponse(isSuccess: true, data: response.data);
      } else {
        return AppResponse(isSuccess: false);
      }
    } on DioException catch (ex) {
      return AppResponse(isSuccess: false, exception: ex);
    }
  }
}

class AppResponse {
  final bool isSuccess;
  final DioException? exception;
  final data;

  String? msg;

  AppResponse({
    this.data,
    this.exception,
    required this.isSuccess,
  }) {
    msg = exception?.response?.data['message'] ?? exception?.message;
  }
}
