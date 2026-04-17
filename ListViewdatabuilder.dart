import 'package:attendance/Homepage.dart';
import 'package:attendance/firebaseservice.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Homepages extends StatefulWidget {
 // final XFile? image;
  const Homepages({super.key});
  @override
  State<Homepages> createState() => _HomepagesState();
}
class _HomepagesState extends State<Homepages> {
  final FirestoreServices firestoreServices = FirestoreServices();
  final TextEditingController textcontroller = TextEditingController();
  // void openNoteBox(){
  //   showDialog(
  //     context: context,
  //     builder: (context)=>AlertDialog(
  //       content: TextField(
  //         controller: textcontroller,
  //       ),
  //       actions: [
  //         ElevatedButton(
  //           onPressed: (){
  //             firestoreServices.addNote(widget.name, widget.dob, widget.address, widget.email);
  //             textcontroller.clear();
  //             Navigator.pop(context);
  //           },
  //           child: Text("Add"),
  //         )
  //       ],
  //     ),
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Center(child: Text('Registered files')),
          actions: [IconButton(onPressed: (){Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HomeScreen(),
            ),
          );}, icon: Icon(Icons.home))],
        ),
        body: StreamBuilder<QuerySnapshot>(
            stream: firestoreServices.getNotestream(),
            builder: (context, snapshot){
              if(snapshot.hasData){
                List noteslist = snapshot.data!.docs;
                print(noteslist);
                return ListView.builder(
                  itemCount: noteslist.length,
                  itemBuilder: (context, index){
                    DocumentSnapshot document = noteslist[index];
                    String docID = document.id;
                    Map<String, dynamic> data = document.data() as Map<String, dynamic>;
                    String Name = data['Name'];
                    String Email = data['email'];
                    String Alnum = data['passcode'];
                    return Center(
                      child: Container(
                        width: double.infinity,
                        padding:  EdgeInsets.all(20),
                        margin:  EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          gradient:  LinearGradient(
                            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 12,
                              offset:  Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:  [
                            /// Title
                            Text(
                              "Name: " +Name,
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                letterSpacing: 1.2,
                              ),
                            ),

                            SizedBox(height: 10),

                            /// Main Text
                            Text(
                              "Email: " +Email,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 6),

                            /// Sub Text
                            Text(
                              "Passcode: " +Alnum,
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }
              else
              {
                return Text('No notes');
              }
            })

    );
  }
}

