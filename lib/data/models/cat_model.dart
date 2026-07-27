import 'dart:convert';

import 'package:cats_app/domain/entities/cat_entity.dart';

CatModel catModelFromJson(String str) => CatModel.fromJson(json.decode(str));

String catModelToJson(CatModel data) => json.encode(data.toJson());

class CatModel {
  final List<Breed>? breeds;
  final String? id;
  final String? url;
  final int? width;
  final int? height;

  CatModel({
    this.breeds,
    this.id,
    this.url,
    this.width,
    this.height,
  });

  factory CatModel.fromJson(Map<String, dynamic> json) => CatModel(
    breeds: json["breeds"] == null ? [] : List<Breed>.from(json["breeds"]!.map((x) => Breed.fromJson(x))),
    id: json["id"],
    url: json["url"],
    width: json["width"],
    height: json["height"],
  );

  Map<String, dynamic> toJson() => {
    "breeds": breeds == null ? [] : List<dynamic>.from(breeds!.map((x) => x.toJson())),
    "id": id,
    "url": url,
    "width": width,
    "height": height,
  };

  CatEntity toEntity() => CatEntity(
    id: id,
    url: url,
    name: breeds?.firstOrNull?.name??'',
    weight: breeds?.firstOrNull?.weight,
    description: breeds?.firstOrNull?.description??'',
    lifeSpan: breeds?.firstOrNull?.lifeSpan??'',
    origin: breeds?.firstOrNull?.origin??'',
  );
}

class Breed {
    final Weight? weight;
    final String? id;
    final String? name;
    final String? temperament;
    final String? origin;
    final String? countryCodes;
    final String? countryCode;
    final String? description;
    final String? lifeSpan;
    final int? indoor;
    final int? adaptability;
    final int? affectionLevel;
    final int? childFriendly;
    final int? catFriendly;
    final int? dogFriendly;
    final int? energyLevel;
    final int? grooming;
    final int? healthIssues;
    final int? intelligence;
    final int? sheddingLevel;
    final int? socialNeeds;
    final int? strangerFriendly;
    final int? vocalisation;
    final int? experimental;
    final int? hairless;
    final int? natural;
    final int? rare;
    final int? rex;
    final int? suppressedTail;
    final int? shortLegs;
    final String? wikipediaUrl;
    final int? hypoallergenic;
    final String? referenceImageId;

    Breed({
        this.weight,
        this.id,
        this.name,
        this.temperament,
        this.origin,
        this.countryCodes,
        this.countryCode,
        this.description,
        this.lifeSpan,
        this.indoor,
        this.adaptability,
        this.affectionLevel,
        this.childFriendly,
        this.catFriendly,
        this.dogFriendly,
        this.energyLevel,
        this.grooming,
        this.healthIssues,
        this.intelligence,
        this.sheddingLevel,
        this.socialNeeds,
        this.strangerFriendly,
        this.vocalisation,
        this.experimental,
        this.hairless,
        this.natural,
        this.rare,
        this.rex,
        this.suppressedTail,
        this.shortLegs,
        this.wikipediaUrl,
        this.hypoallergenic,
        this.referenceImageId,
    });

    factory Breed.fromJson(Map<String, dynamic> json) => Breed(
        weight: json["weight"] == null ? null : Weight.fromJson(json["weight"]),
        id: json["id"],
        name: json["name"],
        temperament: json["temperament"],
        origin: json["origin"],
        countryCodes: json["country_codes"],
        countryCode: json["country_code"],
        description: json["description"],
        lifeSpan: json["life_span"],
        indoor: json["indoor"],
        adaptability: json["adaptability"],
        affectionLevel: json["affection_level"],
        childFriendly: json["child_friendly"],
        catFriendly: json["cat_friendly"],
        dogFriendly: json["dog_friendly"],
        energyLevel: json["energy_level"],
        grooming: json["grooming"],
        healthIssues: json["health_issues"],
        intelligence: json["intelligence"],
        sheddingLevel: json["shedding_level"],
        socialNeeds: json["social_needs"],
        strangerFriendly: json["stranger_friendly"],
        vocalisation: json["vocalisation"],
        experimental: json["experimental"],
        hairless: json["hairless"],
        natural: json["natural"],
        rare: json["rare"],
        rex: json["rex"],
        suppressedTail: json["suppressed_tail"],
        shortLegs: json["short_legs"],
        wikipediaUrl: json["wikipedia_url"],
        hypoallergenic: json["hypoallergenic"],
        referenceImageId: json["reference_image_id"],
    );

    Map<String, dynamic> toJson() => {
        "weight": weight?.toJson(),
        "id": id,
        "name": name,
        "temperament": temperament,
        "origin": origin,
        "country_codes": countryCodes,
        "country_code": countryCode,
        "description": description,
        "life_span": lifeSpan,
        "indoor": indoor,
        "adaptability": adaptability,
        "affection_level": affectionLevel,
        "child_friendly": childFriendly,
        "cat_friendly": catFriendly,
        "dog_friendly": dogFriendly,
        "energy_level": energyLevel,
        "grooming": grooming,
        "health_issues": healthIssues,
        "intelligence": intelligence,
        "shedding_level": sheddingLevel,
        "social_needs": socialNeeds,
        "stranger_friendly": strangerFriendly,
        "vocalisation": vocalisation,
        "experimental": experimental,
        "hairless": hairless,
        "natural": natural,
        "rare": rare,
        "rex": rex,
        "suppressed_tail": suppressedTail,
        "short_legs": shortLegs,
        "wikipedia_url": wikipediaUrl,
        "hypoallergenic": hypoallergenic,
        "reference_image_id": referenceImageId,
    };
}

class Weight {
    final String? imperial;
    final String? metric;

    Weight({
        this.imperial,
        this.metric,
    });

    factory Weight.fromJson(Map<String, dynamic> json) => Weight(
        imperial: json["imperial"],
        metric: json["metric"],
    );

    Map<String, dynamic> toJson() => {
        "imperial": imperial,
        "metric": metric,
    };
}
