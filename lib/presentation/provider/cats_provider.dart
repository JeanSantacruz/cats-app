import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:cats_app/core/errors/failure.dart';
import 'package:cats_app/domain/entities/cat_entity.dart';
import 'package:cats_app/domain/use_cases/get_cats_use_case.dart';

class CatsProvider extends ChangeNotifier {
  final GetCatsUseCase _useCase;
  final List<CatEntity> catsList = [];
  bool isLoading = false;
  bool isFailure = false;
  CatsProvider({required this._useCase});
  Future<void> loadCats() async{
    isLoading = true;
    Either<Failure, List<CatEntity>> response = await _useCase.call();
    response.fold((Failure failure){isFailure = true;}, (List<CatEntity> list){catsList.addAll(list);},);
    isLoading = false;
    notifyListeners();
  }
}