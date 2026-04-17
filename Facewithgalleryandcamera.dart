import 'dart:convert';
import 'dart:io';
import 'package:attendance/Attendance.dart';
import 'package:attendance/Homepage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  File? imageFile;
  final picker = ImagePicker();
  final TextEditingController nameController = TextEditingController();

  String resultMessage = "";

  // 📸 Pick from Gallery
  Future<void> pickFromGallery() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        imageFile = File(picked.path);
      });
    }
  }

  // 📷 Pick from Camera
  Future<void> pickFromCamera() async {
    final picked = await picker.pickImage(source: ImageSource.camera);

    if (picked != null) {
      setState(() {
        imageFile = File(picked.path);
      });
    }
  }

  // ✅ REGISTER FACE FUNCTION
  Future<void> registerFace() async {
    if (imageFile == null || nameController.text.isEmpty) {
      setState(() {
        resultMessage = "Please select image and enter name ❗";
      });
      return;
    }

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse("http://192.168.29.213:5000/upload"),
      );

      request.files.add(
        await http.MultipartFile.fromPath('image', imageFile!.path),
      );

      // request.fields['name'] = nameController.text;

      var response = await request.send();
      var res = await response.stream.bytesToString();

      var decoded = jsonDecode(res);

      setState(() {
        resultMessage = decoded["message"];
      });

      print("Register: $res");

    } catch (e) {
      setState(() {
        resultMessage = "Error: $e";
      });
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text("Register Face"),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E293B),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // 🌟 IMAGE PREVIEW
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E3A8A), Color(0xFF0F172A)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: imageFile != null
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.file(imageFile!, fit: BoxFit.cover),
              )
                  : const Center(
                child: Text(
                  "No Image Selected",
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 👤 NAME INPUT
            TextField(
              controller: nameController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Enter Name",
                hintStyle: const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: const Color(0xFF1E293B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 📸 BUTTONS
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: pickFromCamera,
                    icon: const Icon(Icons.camera_alt),
                    label: const Text("Camera"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: pickFromGallery,
                    icon: const Icon(Icons.photo),
                    label: const Text("Gallery"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🚀 REGISTER BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: registerFace,
                icon: const Icon(Icons.cloud_upload),
                label: const Text("Register Face"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 📢 RESULT MESSAGE
            Text(
              resultMessage,
              style: const TextStyle(color: Colors.green, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}