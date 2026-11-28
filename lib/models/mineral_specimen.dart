import 'dart:io';

import 'mineral_class.dart';
import 'crystal_system.dart';

class MineralSpecimen {
  const MineralSpecimen({
    this.id,
    required this.name,
    this.species,
    this.variety,
    this.mineralClass = MineralClass.unknown,
    this.image,
    this.formula,
    this.hardness,
    this.color,
    this.crystalSystem,
    this.countryOfOrigin,
    this.isFavorite = false,
  });

  final int? id;
  final String name;
  final String? species;
  final String? variety;
  final MineralClass mineralClass;
  final File? image;

  final String? formula;
  final String? hardness;
  final String? color;
  final CrystalSystem? crystalSystem;

  final String? countryOfOrigin;

  final bool isFavorite;

  String get catalogNumber {
    if (id == null) {
      return 'Not assigned';
    }

    return 'MIN-${id.toString().padLeft(4, '0')}';
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'species': species,
      'variety': variety,
      'mineral_class': mineralClass.name,
      'image_path': image?.path,
      'formula': formula,
      'hardness': hardness,
      'color': color,
      'crystal_system': crystalSystem?.name,
      'country_of_origin': countryOfOrigin,
      'is_favorite': isFavorite ? 1 : 0,
    };
  }

  factory MineralSpecimen.fromMap(Map<String, dynamic> map) {
    return MineralSpecimen(
      id: map['id'] as int?,
      name: map['name'] as String,
      species: map['species'] as String?,
      variety: map['variety'] as String?,
      mineralClass: MineralClass.values.byName(map['mineral_class'] as String),
      image: map['image_path'] != null
          ? File(map['image_path'] as String)
          : null,
      formula: map['formula'] as String?,
      hardness: map['hardness'] as String?,
      color: map['color'] as String?,
      crystalSystem: map['crystal_system'] != null
          ? CrystalSystem.values.byName(map['crystal_system'] as String)
          : null,
      countryOfOrigin: map['country_of_origin'] as String?,
      isFavorite: map['is_favorite'] == 1,
    );
  }

  MineralSpecimen copyWithFavorite(bool isFavorite) {
    return MineralSpecimen(
      id: id,
      name: name,
      species: species,
      variety: variety,
      mineralClass: mineralClass,
      image: image,
      formula: formula,
      hardness: hardness,
      color: color,
      crystalSystem: crystalSystem,
      countryOfOrigin: countryOfOrigin,
      isFavorite: isFavorite,
    );
  }
}
