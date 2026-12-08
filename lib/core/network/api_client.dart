import 'package:dio/dio.dart';

abstract final class ApiClient {
  static final dio = Dio(
    BaseOptions(
      baseUrl: 'https://dadosabertos.camara.leg.br/api/v2',
      headers: {'Accept': 'application/json'},
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
}
