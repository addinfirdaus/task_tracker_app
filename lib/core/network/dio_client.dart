import 'package:dio/dio.dart';

import '../constant/api_constant.dart';

class DioClient {

  static final Dio dio = Dio(

    BaseOptions(

      baseUrl: ApiConstants.baseUrl,

      connectTimeout:
      const Duration(seconds: 10),

      receiveTimeout:
      const Duration(seconds: 10),

      headers: {
        "Content-Type":
        "application/json",
      },

    ),

  )
    ..interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
    );
}