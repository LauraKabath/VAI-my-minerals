import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/mineral_specimen.dart';
import '../providers/specimens_provider.dart';
import '../screens/specimen_detail.dart';
import 'specimen_image.dart';

class SpecimenCard extends ConsumerWidget {
  const SpecimenCard({super.key, required this.specimen});

  final MineralSpecimen specimen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      color: colorScheme.surface,
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) =>
                  SpecimenDetailScreen(specimenId: specimen.id!),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  SpecimenImage(image: specimen.image),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: IconButton(
                      tooltip: 'Toggle favorite',
                      style: IconButton.styleFrom(
                        backgroundColor: colorScheme.surface,
                      ),
                      icon: Icon(
                        specimen.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: specimen.isFavorite
                            ? colorScheme.error
                            : colorScheme.primary,
                      ),
                      onPressed: () async {
                        try {
                          await ref
                              .read(specimensProvider.notifier)
                              .toggleFavorite(specimen.id!);
                        } catch (error) {
                          if (!context.mounted) {
                            return;
                          }

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Unable to update favorite'),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    specimen.catalogNumber,
                    style: TextStyle(
                      fontSize: 11,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    specimen.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    specimen.mineralClass.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, color: colorScheme.primary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
