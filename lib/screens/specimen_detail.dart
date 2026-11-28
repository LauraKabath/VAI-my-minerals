import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/mineral_specimen.dart';
import '../providers/specimens_provider.dart';
import '../widgets/specimen_image.dart';

class SpecimenDetailScreen extends ConsumerWidget {
  const SpecimenDetailScreen({super.key, required this.specimenId});

  final int specimenId;

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _detailRow(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value == null || value.trim().isEmpty ? 'Not specified' : value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final specimens = ref.watch(specimensProvider);

    MineralSpecimen? specimen;

    for (final item in specimens) {
      if (item.id == specimenId) {
        specimen = item;
        break;
      }
    }

    if (specimen == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Specimen detail')),
        body: const Center(child: Text('Specimen not found')),
      );
    }

    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Specimen detail'),
        actions: [
          IconButton(
            tooltip: 'Toggle favorite',
            icon: Icon(
              specimen.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: specimen.isFavorite
                  ? colorScheme.error
                  : colorScheme.primary,
            ),
            onPressed: () {
              ref.read(specimensProvider.notifier).toggleFavorite(specimenId);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 250,
                child: SpecimenImage(image: specimen.image),
              ),
            ),
            const SizedBox(height: 16),

            Text(
              specimen.catalogNumber,
              style: TextStyle(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 4),
            Text(
              specimen.name,
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Chip(
                label: Text(specimen.mineralClass.label),
                backgroundColor: colorScheme.secondaryContainer,
              ),
            ),

            _sectionTitle('Basic information'),
            _detailRow('Mineral species', specimen.species),
            _detailRow('Variety', specimen.variety),
            _detailRow('Mineral class', specimen.mineralClass.label),
            const Divider(),

            _sectionTitle('Mineral properties'),
            _detailRow('Chemical formula', specimen.formula),
            _detailRow('Mohs hardness', specimen.hardness),
            _detailRow('Color', specimen.color),
            _detailRow('Crystal system', specimen.crystalSystem?.label),
            const Divider(),

            _sectionTitle('Origin'),
            _detailRow('Country of origin', specimen.countryOfOrigin),
          ],
        ),
      ),
    );
  }
}
