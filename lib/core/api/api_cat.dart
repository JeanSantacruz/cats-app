import 'package:dio/dio.dart';

class ApiCat {
  Dio getDio() {
    Dio dio = Dio();
    dio.options.baseUrl = 'https://api.thecatapi.com';
    dio.options.headers = {
      'x-api-key':
          'live_L2TxfaXyH5ZGkgHWROSNfqzPX8QeLAHDY8ZzN1Z2JC7BwEbAOZhvYezZM7V70GNA'
    };
    return dio;
  }
}
