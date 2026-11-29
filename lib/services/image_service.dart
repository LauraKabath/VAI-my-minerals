import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

class ImageService {
  static Future<Directory> _getImageDirectory() async {
    final appDirectory = await getApplicationDocumentsDirectory();

    final imageDirectory = Directory(
      path.join(appDirectory.path, 'specimen_images'),
    );

    if (!await imageDirectory.exists()) {
      await imageDirectory.create(recursive: true);
    }

    return imageDirectory;
  }

  static Future<File> saveImage(File image) async {
    final directory = await _getImageDirectory();

    final extension = path.extension(image.path);

    final fileName = '${DateTime.now().microsecondsSinceEpoch}$extension';

    return image.copy(path.join(directory.path, fileName));
  }

  static Future<void> deleteImage(File? image) async {
    if (image == null) {
      return;
    }

    final directory = await _getImageDirectory();

    if (!path.isWithin(directory.path, image.path)) {
      return;
    }

    if (await image.exists()) {
      await image.delete();
    }
  }

  static Future<void> deleteImageSafely(File? image) async {
    try {
      await deleteImage(image);
    } on FileSystemException {
      // Chyba pri odstranovani fotografie
    }
  }
}
