import 'package:dio/dio.dart';
import 'package:cats_app/data/models/cat_model.dart';

class CatsRemoteDatasource {
  Dio dio;
  CatsRemoteDatasource({required this.dio});

  Future<List<CatModel>> getCats() async {
    final response = await dio.get(
      '/v1/images/search',
      queryParameters: {'limit': 20, 'has_breeds': 1},
    );

    final data = response.data as List;
    return data.map((catData) => CatModel.fromJson(catData)).toList();
  }
}
