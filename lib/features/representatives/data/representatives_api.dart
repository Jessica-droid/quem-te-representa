import 'package:dio/dio.dart';
import 'package:quem_te_representa/features/representatives/models/representative.dart';

class RepresentativesApi {
  RepresentativesApi(this._dio);

  final Dio _dio;

  Future<List<Representative>> fetchRepresentatives() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/deputados',
      queryParameters: {'ordem': 'ASC', 'ordenarPor': 'nome'},
    );

    final data = response.data!['dados'] as List<dynamic>;
    return data
        .map((r) => Representative.fromJson(r as Map<String, dynamic>))
        .toList();
  }
}
