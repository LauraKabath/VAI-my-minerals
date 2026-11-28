import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.favorite_border,
      title: 'No favorites yet',
      message: 'Mark specimens as favorites to find them here.',
    );
  }
}
