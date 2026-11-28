import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/dummy_specimens.dart';
import '../models/mineral_specimen.dart';

class SpecimensNotifier extends Notifier<List<MineralSpecimen>> {
  @override
  List<MineralSpecimen> build() {
    return [...dummySpecimens];
  }

  void toggleFavorite(int id) {
    state = [
      for (final specimen in state)
        if (specimen.id == id)
          specimen.copyWithFavorite(!specimen.isFavorite)
        else
          specimen,
    ];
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
