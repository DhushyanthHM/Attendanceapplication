import 'package:attendance/Constants.dart';
import 'package:attendance/Homepage.dart' show HomeScreen;
import 'package:attendance/ListViewdatabuilder.dart';
import 'package:attendance/firebaseservice.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart' show LocationPermission, Geolocator, Position, LocationAccuracy;
class PasscodeScreen extends StatefulWidget {
  const PasscodeScreen({super.key});

  @override
  State<PasscodeScreen> createState() => _PasscodeScreenState();
}

class _PasscodeScreenState extends State<PasscodeScreen> {
  final int length = 5;
  String message = "";
  final double officeLat = 12.964839;
  final double officeLng = 77.645696;
  final FirestoreServices firestoreServices = FirestoreServices();
  late List<TextEditingController> controllers;
  late List<FocusNode> focusNodes;

  @override
  void initState() {
    super.initState();
    markAttendance();
    controllers = List.generate(length, (_) => TextEditingController());
    focusNodes = List.generate(length, (_) => FocusNode());
  }

  @override
  void dispose() {
    for (var c in controllers) {
      c.dispose();
    }
    for (var f in focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value, int index) {
    if (value.isNotEmpty) {
      // Move to next box
      if (index < length - 1) {
        FocusScope.of(context).requestFocus(focusNodes[index + 1]);
      } else {
        FocusScope.of(context).unfocus();
        _submitCode();
      }
    } else {
      // Move back on delete
      if (index > 0) {
        FocusScope.of(context).requestFocus(focusNodes[index - 1]);
      }
    }
  }

  void _submitCode() {
    String code = controllers.map((c) => c.text).join();
    if(List_of_passcode.contains(code)){
      firestoreServices.checkIn(code);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => HomeScreen(),
        ),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("CHECKED IN",style: TextStyle(color: Colors.blue, fontSize: 20, fontWeight: FontWeight.bold),)),
      );
    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Code entered doesn't exits")),
      );
    }
  }

  // Widget _buildBox(int index) {
  //   return SizedBox(
  //     width: 50,
  //     child: TextField(
  //       controller: controllers[index],
  //       focusNode: focusNodes[index],
  //       textAlign: TextAlign.center,
  //       maxLength: 1,
  //       style: const TextStyle(fontSize: 20),
  //       decoration: const InputDecoration(
  //         counterText: "",
  //         border: OutlineInputBorder(),
  //       ),
  //       inputFormatters: [
  //         FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]')),
  //       ],
  //       textCapitalization: TextCapitalization.characters,
  //       onChanged: (value) => _onChanged(value, index),
  //     ),
  //   );
  // }
  Widget _buildBox(int index) {
    return Container(
      width: 55,
      height: 60,
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: TextField(
        controller: controllers[index],
        focusNode: focusNodes[index],
        textAlign: TextAlign.center,
        maxLength: 1,
        style: const TextStyle(
          fontSize: 22,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
        decoration: const InputDecoration(
          counterText: "",
          border: InputBorder.none,
        ),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]')),
        ],
        textCapitalization: TextCapitalization.characters,
        onChanged: (value) => _onChanged(value, index),
      ),
    );
  }

  Future<void> markAttendance() async{
    try {
      // 🔐 Request Permission
      LocationPermission permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        setState(() {
          message = "Location permission denied";
        });
        return;
      }

      // 📍 Get Current Location
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // 📏 Calculate Distance
      double distance = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        officeLat,
        officeLng,
      );

      if (distance <= 100) {
        setState(() {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("You are within 100 meters")),
          );
        });
      } else {
        setState(() {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("You are outside 100 meters")),
          );
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HomeScreen(),
            ),
          );
        });
      }
    } catch (e) {
      setState(() {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${e.toString()}")),
        );
      });
    }
  }


  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     appBar: AppBar(
  //       title: const Text("Enter Passcode"),
  //     ),
  //     body: Center(
  //       child: Row(
  //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  //         children: List.generate(length, (index) => _buildBox(index)),
  //       ),
  //     ),
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text("Secure Check-In"),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E293B),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // 🔐 ICON
            const Icon(
              Icons.lock_outline,
              size: 70,
              color: Colors.white70,
            ),

            const SizedBox(height: 20),

            // 🏷️ TITLE
            const Text(
              "Enter Passcode",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),

            const SizedBox(height: 10),

            // ✏️ SUBTITLE
            const Text(
              "Enter your 5-digit secure code to check in",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),

            const SizedBox(height: 30),

            // 🔢 PASSCODE BOXES
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(length, (index) => _buildBox(index)),
            ),

            const SizedBox(height: 30),

            // 📍 OPTIONAL MESSAGE (location / error)
            Text(
              message,
              style: const TextStyle(
                color: Colors.orange,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}