import 'package:dio/dio.dart';
import 'package:flutter_advanced_course/core/helpers/constants.dart';
import 'package:flutter_advanced_course/core/helpers/shared_pref_helpers.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'api_constants.dart'; // تأكد من صحة مسار الاستيراد حسب مشروعك

class DioFactory {
  /// private constructor as I don't want to allow creating an instance of this class
  DioFactory._();

  static Dio? dio;

  static Dio getDio() {
    Duration timeOut = const Duration(seconds: 60);

    if (dio == null) {
      dio = Dio();
      dio!
        ..options.baseUrl = ApiConstants.apiBaseUrl
        ..options.connectTimeout = timeOut
        ..options.receiveTimeout = timeOut
        ..options.headers = {'Accept': 'application/json'};
      addDioHedeaders();
      addDioInterceptor();
      return dio!;
    } else {
      return dio!;
    }
  }

  static void addDioHedeaders() async {
    dio?.options.headers = {'Accept': 'application/json'};
    dio?.options.headers = {
      'Authorization':
          'Bearer ${await SharedPrefHelper.getSecuredString(SharedPrefKeys.userToken)}',
    };
  }

  static void setTokenIntoHeaderAfterLogin(String token) {
  dio?.options.headers = {
    ...dio?.options.headers ?? {},
    'Authorization': 'Bearer $token',
  };
}

  static void addDioInterceptor() {
    dio?.interceptors.add(
      PrettyDioLogger(
        requestBody: true,
        requestHeader: true,
        responseHeader: true,
      ),
    );
  }
}
