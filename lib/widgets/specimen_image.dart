import 'dart:io';

import 'package:flutter/material.dart';

class SpecimenImage extends StatelessWidget {
  const SpecimenImage({super.key, required this.image});

  final File? image;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Widget placeholder() {
      return Container(
        color: colorScheme.secondaryContainer,
        alignment: Alignment.center,
        child: Icon(
          Icons.diamond_outlined,
          size: 48,
          color: colorScheme.primary,
        ),
      );
    }

    if (image == null) {
      return placeholder();
    }

    return Image.file(
      image!,
      width: double.infinity,
      height: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return placeholder();
      },
    );
  }
}
