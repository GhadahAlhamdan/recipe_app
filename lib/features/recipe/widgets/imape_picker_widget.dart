import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerWidget extends StatelessWidget {
  final ValueNotifier<String?> imageNotifier;
  const ImagePickerWidget({super.key, required this.imageNotifier});

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (pickedFile != null) {
      imageNotifier.value = pickedFile.path;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ElevatedButton(
          onPressed: pickImage,
          style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF0A400C)),
          child: Icon(Icons.photo_library, color: Colors.white),
        ),
        SizedBox(width: 12),
        ValueListenableBuilder<String?>(
          valueListenable: imageNotifier,
          builder: (context, path, _) {
            if (path == null) return SizedBox();
            return ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                File(path),
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            );
          },
        ),
      ],
    );
  }
}
