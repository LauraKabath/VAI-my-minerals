enum CrystalSystem {
  triclinic('Triclinic'),
  monoclinic('Monoclinic'),
  orthorhombic('Orthorhombic'),
  tetragonal('Tetragonal'),
  trigonal('Trigonal'),
  hexagonal('Hexagonal'),
  cubic('Cubic'),
  amorphous('Amorphous'),
  unknown('Unknown');

  const CrystalSystem(this.label);

  final String label;
}
