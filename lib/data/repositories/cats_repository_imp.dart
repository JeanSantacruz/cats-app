import 'package:dartz/dartz.dart';
import 'package:cats_app/core/errors/failure.dart';
import 'package:cats_app/data/datasources/remote_datasources/cats_remote_datasource.dart';
import 'package:cats_app/data/models/cat_model.dart';
import 'package:cats_app/domain/entities/cat_entity.dart';
import 'package:cats_app/domain/repositories/cats_repository.dart';

class CatsRepositoryImp implements CatsRepository {
  final CatsRemoteDatasource datasource;
  CatsRepositoryImp({required this.datasource});

  @override
  Future<Either<Failure, List<CatEntity>>> getCats() async {
    try {
      final List<CatModel> response = await datasource.getCats();
      print('response: $response');
      return Right(response.map((catModel) => catModel.toEntity()).toList());
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
