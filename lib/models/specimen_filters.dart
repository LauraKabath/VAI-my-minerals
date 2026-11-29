import 'mineral_class.dart';
import 'crystal_system.dart';

class SpecimenFilters {
  const SpecimenFilters({
    this.mineralClass,
    this.crystalSystem,
    this.countryOfOrigin,
  });

  final MineralClass? mineralClass;
  final CrystalSystem? crystalSystem;
  final String? countryOfOrigin;

  int get activeCount {
    return [
      mineralClass,
      crystalSystem,
      countryOfOrigin,
    ].where((value) => value != null).length;
  }

  bool get hasActiveFilters => activeCount > 0;
}
