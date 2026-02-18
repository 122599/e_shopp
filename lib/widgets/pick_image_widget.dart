import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart';

class PickImageWidget extends StatelessWidget {
  const PickImageWidget({
    super.key,
    required this.pickedImage,
    required this.function,
  });

  final XFile? pickedImage;
  final Function function;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey),
          ),
          child: pickedImage == null
              ? const Icon(Icons.image, size: 50, color: Colors.grey)
              : ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: kIsWeb
                      ? Image.network(pickedImage!.path, fit: BoxFit.cover)
                      : Image.file(File(pickedImage!.path), fit: BoxFit.cover),
                ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: IconButton(
            onPressed: () => function(),
            icon: const Icon(Icons.camera_alt),
            color: Colors.blue,
          ),
        ),
      ],
    );
  }
}
