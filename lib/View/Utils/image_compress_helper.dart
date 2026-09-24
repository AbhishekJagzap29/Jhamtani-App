import 'dart:developer';
import 'dart:io';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class ImageCompressHelper {
  /// Compresses an image at [imagePath] using native hardware compression.
  /// Returns compressed file path or original file path if compression fails.
  static Future<String?> compressImage(
    String imagePath, {
    int quality = 60,
    int minWidth = 1280,
    int minHeight = 1280,
  }) async {
    try {
      final File originalFile = File(imagePath);

      if (!await originalFile.exists()) {
        log("❌ Image file does not exist: $imagePath");
        return null;
      }

      final Directory tempDir = await getTemporaryDirectory();
      final String targetPath = p.join(
        tempDir.path,
        'compressed_${DateTime.now().millisecondsSinceEpoch}.jpg',
      );

      final XFile? compressedFile =
          await FlutterImageCompress.compressAndGetFile(
        originalFile.absolute.path,
        targetPath,
        quality: quality,
        minWidth: minWidth,
        minHeight: minHeight,
        format: CompressFormat.jpeg,
      );

      if (compressedFile == null) {
        log("❌ Native image compression failed: $imagePath");
        return originalFile.path;
      }

      final File finalFile = File(compressedFile.path);
      final int originalSize = await originalFile.length();
      final int compressedSize = await finalFile.length();

      log(
        "📸 IMAGE COMPRESSED: "
        "${p.basename(imagePath)} | "
        "${(originalSize / 1024).toStringAsFixed(2)} KB → "
        "${(compressedSize / 1024).toStringAsFixed(2)} KB",
      );

      return finalFile.path;
    } catch (e, stackTrace) {
      log("❌ Image compression error: $e");
      log("📄 StackTrace: $stackTrace");
      return imagePath;
    }
  }
}
