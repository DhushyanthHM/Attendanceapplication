import 'dart:io';
import 'package:attendance/Constants.dart';
import 'package:attendance/ListViewdatabuilder.dart';
import 'package:attendance/firebaseservice.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart'
    show LocationPermission, Geolocator, Position, LocationAccuracy;
import 'package:image_picker/image_picker.dart';
import 'dart:math';
import 'dart:convert';
import 'package:http/http.dart' as http;

class RegistrationScreen extends StatefulWidget {
  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  String message = "";
  final FirestoreServices firestoreServices = FirestoreServices();

  // 📍 Office Location (CHANGE THIS)
  final double officeLat = 12.964839;
  final double officeLng = 77.645696;
  TextEditingController nameController = TextEditingController();
  TextEditingController dobController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  ImagePicker imagePicker = ImagePicker();
  XFile? file;
  XFile? pickedFile;

  Future<void> _pickImage() async {
    try {
      pickedFile = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 75,
      );

      if (pickedFile != null) {
        setState(() {
          file = pickedFile;
        });
      } else {
        print("No image selected");
      }
    } catch (e) {
      print("Error picking image: $e");
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        dobController.text =
            "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      });
    }
  }

  String generateCode(int length) {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    Random random = Random();

    return String.fromCharCodes(
      Iterable.generate(
        length,
        (_) => chars.codeUnitAt(random.nextInt(chars.length)),
      ),
    );
  }

  Future<void> markAttendance() async {
    await firestoreServices.addNote(
      nameController.text,
      dobController.text,
      addressController.text,
      emailController.text,
    );
    nameController.clear();
    dobController.clear();
    addressController.clear();
    emailController.clear();
    // uploadImage(pickedFile!.path);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => Homepages()),
    );
  }
  // Future<void> uploadImage(String path) async {
  //   try {
  //     print("Calling API...🔥");
  //     print("Image path: $path");
  //     File file = File(path);
  //     print("File exists: ${file.existsSync()}");
  //
  //     var request = http.MultipartRequest(
  //       'POST',
  //       Uri.parse("http://192.168.29.213:5000/register"),
  //     );
  //
  //     // Add image file
  //     request.files.add(
  //       await http.MultipartFile.fromPath('image', path),
  //     );
  //
  //     // Optional (only if needed in backend)
  //     request.fields['name'] = "John";
  //     // ✅ SEND REQUEST (IMPORTANT FIX)
  //     //var response = await request.send();
  //     print("Before send...");
  //
  //     var response = await request.send()
  //         .timeout(Duration(seconds: 10));
  //     print("After send...");
  //
  //     // Convert response
  //     var res = await response.stream.bytesToString();
  //     print("Calling API...🔥");
  //
  //     print("Status: ${response.statusCode}");
  //     print("Body: $res");
  //
  //   } catch (e) {
  //     print("ERROR: $e");
  //   }
  //   print("Calling API...🔥");
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registration Screen"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              //       ElevatedButton(
              //           onPressed: () {
              // print("Button clicked 🔥");
              // uploadImage(); // or your function
              // }, child: Text("check In")),
              //       // 👇 Image Picker
              // Center(
              //   child: GestureDetector(
              //     onTap: _pickImage,
              //     child: CircleAvatar(
              //       radius: 60,
              //       backgroundColor: Colors.grey[300],
              //       backgroundImage: file != null
              //           ? FileImage(File(file!.path))
              //           : null,
              //       child: file == null
              //           ? Icon(Icons.camera_alt, size: 40)
              //           : null,
              //     ),
              //   ),
              // ),
              SizedBox(height: 20),

              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Please enter your name" : null,
              ),
              SizedBox(height: 16),

              TextFormField(
                controller: dobController,
                readOnly: true,
                onTap: () => _selectDate(context),
                decoration: InputDecoration(
                  labelText: "Date of Birth",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Please select your DOB" : null,
              ),
              SizedBox(height: 16),

              TextFormField(
                controller: addressController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: "Address",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Please enter your address" : null,
              ),
              SizedBox(height: 16),

              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Please enter your email";
                  }
                  if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                    return "Enter a valid email";
                  }
                  return null;
                },
              ),
              SizedBox(height: 24),

              ElevatedButton(
                  onPressed: () async {
                    await  markAttendance();// 👈 MUST use await
                  },
                child: Text("Register"),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
              Text(message, style: TextStyle(color: Colors.red, fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}

// class DisplayScreen extends StatelessWidget {
//   final String name;
//   final String dob;
//   final String address;
//   final String email;
//   final XFile? image;
//
//   DisplayScreen({
//     required this.name,
//     required this.dob,
//     required this.address,
//     required this.email,
//     this.image,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("User Details"),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             // 👇 Profile Image
//             CircleAvatar(
//               radius: 60,
//               backgroundImage: image != null
//                   ? FileImage(File(image!.path))
//                   : null,
//               child: image == null
//                   ? Icon(Icons.person, size: 40)
//                   : null,
//             ),
//
//             SizedBox(height: 20),
//
//             Card(
//               elevation: 4,
//               child: Column(
//                 children: [
//                   ListTile(
//                     leading: Icon(Icons.person),
//                     title: Text("Name"),
//                     subtitle: Text(name),
//                   ),
//                   ListTile(
//                     leading: Icon(Icons.cake),
//                     title: Text("Date of Birth"),
//                     subtitle: Text(dob),
//                   ),
//                   ListTile(
//                     leading: Icon(Icons.home),
//                     title: Text("Address"),
//                     subtitle: Text(address),
//                   ),
//                   ListTile(
//                     leading: Icon(Icons.email),
//                     title: Text("Email"),
//                     subtitle: Text(email),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
