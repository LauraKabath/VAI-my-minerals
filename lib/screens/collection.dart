import 'package:flutter/material.dart';

import '../widgets/empty_state.dart';

class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EmptyState(
      icon: Icons.diamond_outlined,
      title: 'Your collection is empty',
      message: 'Add your first mineral specimen to start your collection.',
    );
  }
}
