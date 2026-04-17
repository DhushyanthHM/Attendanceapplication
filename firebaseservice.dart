import 'package:attendance/Constants.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'dart:math';
class FirestoreServices{
  final CollectionReference notes = FirebaseFirestore.instance.collection('notes');
  final CollectionReference Login = FirebaseFirestore.instance.collection('Checkinout');
  List<String> Emails = [];
  late String code;
  late final doc;

  Future<void> addNote(String name, String dob, String address, String email) {
     code = List.generate(
       5,
           (index) => 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
       [Random().nextInt(36)],
     ).join();
     List_of_passcode.add(code);
     List_of_checkintime.add(DateTime.now());
     return notes.add({
       'Name':name,
       'dob':dob,
       'address':address,
       'email':email,
       'passcode':code,
       'timestamp':DateTime.now(),
     });
   }

  Future<void> checkIn(code) async {
    attendanceMap[code] = DateTime.now();
    doc = await Login.add({
      'checkoutcount': 0,
      'checkIn': DateTime.now(),
      'checkOut': '',
    });
    List_of_codeanddocid[code]=doc.id;
   }

   Future<void> Updatecheckouttime(String? id) {
     return Login.doc(id).update({
       'checkoutcount': FieldValue.increment(1),
       'checkOut': DateTime.now(),
     });
   }

   List<String> returnpasscodelist(){
    return List_of_passcode;
   }

   Stream<QuerySnapshot> getNotestream(){
    final noteStream =
    notes.snapshots();
    return noteStream;
  }
}