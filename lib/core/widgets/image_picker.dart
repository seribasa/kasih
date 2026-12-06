import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class ModalPickerImage {
  static final ImagePicker _imagePicker = ImagePicker();

  static Future<File?> _imgFromCamera(context) async {
    final XFile? image = await _imagePicker.pickImage(source: ImageSource.camera);
    if (image != null) {
      final File imagePath = File(image.path);
      return imagePath;
    }
    return null;
  }

  static Future<File?> _imgFromGallery(context) async {
    final XFile? image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );
    if (image != null) {
      final File imagePath = File(image.path);
      return imagePath;
    }
    return null;
  }

  static void showPicker(BuildContext context, void Function(File) callback) {
    showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Photo Library'),
                onTap: () async {
                  final file = await _imgFromGallery(context);
                  if (file != null) {
                    callback(file);
                  }
                  if (!context.mounted) return;
                  context.pop();
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_camera),
                title: Text('Camera'),
                onTap: () async {
                  final file = await _imgFromCamera(context);
                  if (file != null) {
                    callback(file);
                  }
                  if (!context.mounted) return;
                  context.pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
