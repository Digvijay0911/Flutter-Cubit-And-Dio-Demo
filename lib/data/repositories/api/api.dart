import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class Api {
  Dio dio = Dio();

  Api() {
    dio.options.baseUrl = "https://jsonplaceholder.typicode.com";
    dio.options.headers = {
      'User-Agent':
          'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/115.0 Safari/537.36',
      'Accept': 'application/json, text/plain, */*',
      'Accept-Language': 'en-US,en;q=0.9',
    };
    dio.options.connectTimeout = const Duration(seconds: 15);
    dio.interceptors.add(PrettyDioLogger());
  }

  Dio get sendRequest => dio;
}
