import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/specimens_provider.dart';
import '../widgets/empty_state.dart';
import '../widgets/specimens_grid.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final specimens = ref.watch(favoriteSpecimensProvider);

    if (specimens.isEmpty) {
      return const EmptyState(
        icon: Icons.favorite_border,
        title: 'No favorites yet',
        message: 'Mark specimens as favorites to find them here.',
      );
    }

    return SpecimensGrid(specimens: specimens);
  }
}
