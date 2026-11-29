import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'specimen_image.dart';

class ImageInput extends StatefulWidget {
  const ImageInput({
    super.key,
    required this.image,
    required this.onSelectImage,
    this.enabled = true,
  });

  final File? image;
  final void Function(File?) onSelectImage;
  final bool enabled;

  @override
  State<ImageInput> createState() => _ImageInputState();
}

class _ImageInputState extends State<ImageInput> {
  final ImagePicker _picker = ImagePicker();

  bool _isPicking = false;

  Future<void> _pickImage(ImageSource source) async {
    if (_isPicking || !widget.enabled) {
      return;
    }

    setState(() {
      _isPicking = true;
    });

    try {
      final pickedImage = await _picker.pickImage(
        source: source,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 85,
      );

      if (pickedImage == null || !mounted) {
        return;
      }

      widget.onSelectImage(File(pickedImage.path));
    } catch (error) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Unable to select photo')));
    } finally {
      if (mounted) {
        setState(() {
          _isPicking = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final canPick = widget.enabled && !_isPicking;

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            width: double.infinity,
            height: 200,
            child: SpecimenImage(image: widget.image),
          ),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: canPick
                    ? () => _pickImage(ImageSource.camera)
                    : null,
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text('Camera'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: canPick
                    ? () => _pickImage(ImageSource.gallery)
                    : null,
                icon: const Icon(Icons.photo_library_outlined),
                label: const Text('Gallery'),
              ),
            ),
          ],
        ),

        if (widget.image != null)
          TextButton.icon(
            onPressed: canPick ? () => widget.onSelectImage(null) : null,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Remove photo'),
          ),
      ],
    );
  }
}
