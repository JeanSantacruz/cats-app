import 'package:flutter/material.dart';
import 'package:cats_app/domain/entities/cat_entity.dart';

class CatDetail extends StatelessWidget {
  final CatEntity cat;
  const CatDetail({
    required this.cat,
    super.key
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detalles'),),
      body: Center(
        child: Text('Cat detail: ${cat.name}'),
      ),
      );
  }
}