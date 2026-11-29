import 'package:flutter_riverpod/flutter_riverpod.dart';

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
    final id = await SpecimenDatabase.insertSpecimen(specimen);

    final data = specimen.toMap();
    data['id'] = id;

    final newSpecimen = MineralSpecimen.fromMap(data);

    state = [newSpecimen, ...state];
  }

  Future<void> updateSpecimen(MineralSpecimen specimen) async {
    await SpecimenDatabase.updateSpecimen(specimen);

    state = [
      for (final item in state)
        if (item.id == specimen.id) specimen else item,
    ];
  }

  Future<void> deleteSpecimen(int id) async {
    await SpecimenDatabase.deleteSpecimen(id);

    state = state.where((specimen) => specimen.id != id).toList();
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
