import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showErrorSnackBar(String message) {
  Get.snackbar(
    "Error",
    message,
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: Colors.red,
    colorText: Colors.white,
  );
}

extension Base64ImageExtension on String? {
  /// Converts a base64-encoded image string into a MemoryImage
  MemoryImage? toMemoryImageOrNull() {
    if (this == null || this!.isEmpty) return null;

    try {
      final base64Str = this!.contains(',') ? this!.split(',').last : this!;
      final bytes = base64Decode(base64Str);
      return MemoryImage(bytes);
    } catch (e) {
      debugPrint('Failed to decode base64: $e');
      return null;
    }
  }
}

String getMimeType(File file) {
  final extension = file.path.split('.').last.toLowerCase();
  switch (extension) {
    case 'png':
      return 'image/png';
    case 'jpg':
    case 'jpeg':
      return 'image/jpeg';
    case 'webp':
      return 'image/webp';
    default:
      return 'application/octet-stream'; // fallback
  }
}