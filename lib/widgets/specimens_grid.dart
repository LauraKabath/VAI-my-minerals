import 'package:flutter/material.dart';

import '../models/mineral_specimen.dart';
import 'specimen_card.dart';

class SpecimensGrid extends StatelessWidget {
  const SpecimensGrid({super.key, required this.specimens});

  final List<MineralSpecimen> specimens;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisExtent: 230,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: specimens.length,
      itemBuilder: (context, index) {
        return SpecimenCard(specimen: specimens[index]);
      },
    );
  }
}
