import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/specimens_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/specimens_grid.dart';

class CollectionScreen extends ConsumerWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final specimens = ref.watch(specimensProvider);

    if (specimens.isEmpty) {
      return const EmptyState(
        icon: Icons.diamond_outlined,
        title: 'Your collection is empty',
        message: 'Add your first mineral specimen to start your collection.',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Text(
            '${specimens.length} '
            '${specimens.length == 1 ? 'specimen' : 'specimens'}',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        Expanded(child: SpecimensGrid(specimens: specimens)),
      ],
    );
  }
}
