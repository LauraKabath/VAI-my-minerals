import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'dart:io';

import '../services/image_service.dart';
import '../models/mineral_specimen.dart';
import '../services/specimen_database.dart';

class SpecimensNotifier extends Notifier<List<MineralSpecimen>> {
  @override
  List<MineralSpecimen> build() {
    return [];
  }

  Future<void> loadSpecimens() async {
    state = await SpecimenDatabase.getSpecimens();
  }

  Future<void> addSpecimen(MineralSpecimen specimen) async {
    File? savedImage;

    final data = specimen.toMap();

    try {
      if (specimen.image != null) {
        savedImage = await ImageService.saveImage(specimen.image!);
      }

      data['image_path'] = savedImage?.path;

      final newSpecimen = MineralSpecimen.fromMap(data);

      final id = await SpecimenDatabase.insertSpecimen(newSpecimen);

      data['id'] = id;
    } catch (error) {
      await ImageService.deleteImageSafely(savedImage);
      rethrow;
    }

    state = [MineralSpecimen.fromMap(data), ...state];
  }

  Future<void> updateSpecimen(MineralSpecimen specimen) async {
    final oldSpecimen = state.firstWhere((item) => item.id == specimen.id);

    final oldImage = oldSpecimen.image;

    final imageChanged = oldImage?.path != specimen.image?.path;

    File? savedImage;

    final data = specimen.toMap();

    late final MineralSpecimen updatedSpecimen;

    try {
      if (imageChanged && specimen.image != null) {
        savedImage = await ImageService.saveImage(specimen.image!);

        data['image_path'] = savedImage.path;
      }

      updatedSpecimen = MineralSpecimen.fromMap(data);

      await SpecimenDatabase.updateSpecimen(updatedSpecimen);
    } catch (error) {
      await ImageService.deleteImageSafely(savedImage);
      rethrow;
    }

    state = [
      for (final item in state)
        if (item.id == updatedSpecimen.id) updatedSpecimen else item,
    ];

    if (imageChanged) {
      await ImageService.deleteImageSafely(oldImage);
    }
  }

  Future<void> deleteSpecimen(int id) async {
    final specimen = state.firstWhere((item) => item.id == id);

    await SpecimenDatabase.deleteSpecimen(id);

    state = state.where((item) => item.id != id).toList();

    await ImageService.deleteImageSafely(specimen.image);
  }

  Future<void> toggleFavorite(int id) async {
    final specimen = state.firstWhere((item) => item.id == id);

    final updatedSpecimen = specimen.copyWithFavorite(!specimen.isFavorite);

    await updateSpecimen(updatedSpecimen);
  }
}

final specimensProvider =
    NotifierProvider<SpecimensNotifier, List<MineralSpecimen>>(
      SpecimensNotifier.new,
    );

final favoriteSpecimensProvider = Provider<List<MineralSpecimen>>((ref) {
  final specimens = ref.watch(specimensProvider);

  return specimens.where((specimen) => specimen.isFavorite).toList();
});
