import 'package:dartz/dartz.dart';
import 'package:cats_app/core/errors/failure.dart';
import 'package:cats_app/domain/entities/cat_entity.dart';

abstract class CatsRepository {
  Future<Either<Failure, List<CatEntity>>> getCats();
}
