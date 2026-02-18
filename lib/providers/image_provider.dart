import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/image_mode.dart';

class ImageProviderModel extends ChangeNotifier {
  final List<ImageModel> _images = [];
  List<ImageModel> get images => _images;

  bool _isUploading = false;
  bool get isUploading => _isUploading;

  int _uploadProgress = 0;
  int get uploadProgress => _uploadProgress;

  int _totalImages = 0;
  int get totalImages => _totalImages;

  ImageProviderModel() {
    _loadImages();
  }

  Future<void> _loadImages() async {
    final prefs = await SharedPreferences.getInstance();
    final imageData = prefs.getStringList('images') ?? [];
    
    for (var data in imageData) {
      final parts = data.split('|');
      if (parts.length == 2) {
        _images.add(ImageModel(
          base64: parts[0],
          aspectRatio: double.parse(parts[1]),
        ));
      }
    }
    notifyListeners();
  }

  Future<void> _saveImages() async {
    final prefs = await SharedPreferences.getInstance();
    final imageData = _images.map((img) => '${img.base64}|${img.aspectRatio}').toList();
    await prefs.setStringList('images', imageData);
  }

  Future<void> pickImages() async {
    final picker = ImagePicker();
    final pickedFiles = await picker.pickMultiImage();

    if (pickedFiles.isEmpty) return;

    _isUploading = true;
    _totalImages = pickedFiles.length;
    _uploadProgress = 0;
    notifyListeners();

    for (var file in pickedFiles) {
      await _processImage(file);
      _uploadProgress++;
      notifyListeners();
    }

    _isUploading = false;
    notifyListeners();
    await _saveImages();
  }

  Future<void> _processImage(XFile file) async {
    try {
      final bytes = await File(file.path).readAsBytes();
      final base64String = base64Encode(bytes);

      final decodedImage = await decodeImageFromList(bytes);
      final aspectRatio = decodedImage.width / decodedImage.height;

      _images.add(
        ImageModel(
          base64: base64String,
          aspectRatio: aspectRatio,
        ),
      );
    } catch (e) {
      debugPrint('Error processing image: $e');
    }
  }

  void removeImage(int index) {
    _images.removeAt(index);
    notifyListeners();
    _saveImages();
  }
}
