import 'package:dio/dio.dart';

class ApiClient {
  ApiClient() {
    _dio.options.baseUrl = 'https://jsonplaceholder.typicode.com/';
    _dio.options.headers = {'Content-Type': 'application/json; charset=UTF-8'};
  }
  final Dio _dio = Dio();

  Dio get dio => _dio;
}
