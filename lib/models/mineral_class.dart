enum MineralClass {
  nativeElements('Native Elements'),
  sulfides('Sulfides'),
  oxides('Oxides and Hydroxides'),
  halides('Halides'),
  carbonates('Carbonates and Nitrates'),
  borates('Borates'),
  sulfates('Sulfates'),
  phosphates('Phosphates'),
  silicates('Silicates'),
  organicCompounds('Organic Compounds'),
  other('Other'),
  unknown('Unknown');

  const MineralClass(this.label);

  final String label;
}
