import 'package:dio/dio.dart';

class ApiClient {
  late final Dio dio;
  final _baseUrl = "https://jsonplaceholder.typicode.com/";

  ApiClient() {
    dio = Dio(BaseOptions(baseUrl: _baseUrl));
  }
}
