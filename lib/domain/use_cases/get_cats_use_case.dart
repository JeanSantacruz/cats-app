import 'package:dartz/dartz.dart';
import 'package:cats_app/core/errors/failure.dart';
import 'package:cats_app/domain/entities/cat_entity.dart';
import 'package:cats_app/domain/repositories/cats_repository.dart';

class GetCatsUseCase {
  final CatsRepository repository;
  GetCatsUseCase({required this.repository});

  Future<Either<Failure, List<CatEntity>>> call() {
    return repository.getCats();
  }
}
