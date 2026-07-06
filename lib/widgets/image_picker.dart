import 'dart:io';

import 'package:contact/widgets/app_sheet.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../core/app_colors/app_colors.dart';

enum AppImageSource { camera, gallery, both }

class AppImagePicker {
  AppImagePicker._();

  static final ImagePicker _picker = ImagePicker();

  static Future<ImagePickerResult> pick({
    AppImageSource source = AppImageSource.both,
    int? maxImages,
  }) async {
    switch (source) {
      case AppImageSource.camera:
        return _pickCamera();

      case AppImageSource.gallery:
        return _pickGallery(maxImages);

      case AppImageSource.both:
        final selected = await _showSourceSheet();

        if (selected == null) {
          return const ImagePickerResult(images: []);
        }

        if (selected == AppImageSource.camera) {
          return _pickCamera();
        }

        return _pickGallery(maxImages);
    }
  }

  static Future<ImagePickerResult> _pickCamera() async {
    final file = await _picker.pickImage(source: ImageSource.camera);

    if (file == null) {
      return const ImagePickerResult(images: []);
    }

    return ImagePickerResult(images: [File(file.path)]);
  }

  static Future<ImagePickerResult> _pickGallery(int? maxImages) async {
    if (maxImages == 1) {
      final file = await _picker.pickImage(source: ImageSource.gallery);

      if (file == null) {
        return const ImagePickerResult(images: []);
      }

      return ImagePickerResult(images: [File(file.path)]);
    }

    final files = await _picker.pickMultiImage();

    if (files.isEmpty) {
      return const ImagePickerResult(images: []);
    }

    var images = files.map((e) => File(e.path)).toList();

    if (maxImages != null && images.length > maxImages) {
      images = images.take(maxImages).toList();
    }

    return ImagePickerResult(images: images);
  }

  static Future<AppImageSource?> _showSourceSheet() {
    return AppSheet.show(
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera, color: AppColors.gold),
              title: const Text(
                'Camera',
                style: TextStyle(color: AppColors.lightBlue),
              ),
              onTap: () {
                Navigator.pop(context, AppImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: AppColors.gold),
              title: const Text(
                'Gallery',
                style: TextStyle(color: AppColors.lightBlue),
              ),
              onTap: () {
                Navigator.pop(context, AppImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class ImagePickerResult {
  const ImagePickerResult({required this.images});

  final List<File> images;

  bool get hasImage => images.isNotEmpty;

  File? get image => hasImage ? images.first : null;
}
