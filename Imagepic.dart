import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerScreen extends StatefulWidget {
  @override
  _ImagePickerScreenState createState() => _ImagePickerScreenState();
}

class _ImagePickerScreenState extends State<ImagePickerScreen> {
  ImagePicker imagePicker = ImagePicker();
  XFile? file;

  _imgFromCamera() async {
     final XFile? image = await imagePicker.pickImage(source: ImageSource.gallery);
     setState(() {
       file = image;
     });
     print('Image picked');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Image Picker"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _imgFromCamera,
              child: Text("Pick Image"),
            ),
          ],
        ),
      ),
    );
  }
}