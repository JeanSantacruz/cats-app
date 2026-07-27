import 'package:cats_app/data/models/cat_model.dart';

class CatEntity {
    final String? id;
    final String? url;
    final String? name;
    final Weight? weight;
    final String? origin;
    final String? lifeSpan;
    final String? description;

    CatEntity({
        this.id,
        this.url,
        this.description,
        this.origin,
        this.lifeSpan,
        this.name,
        this.weight
    });
}