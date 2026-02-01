import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/screens/create_note/create_note.dart';
import 'package:todo_app/services/note_service.dart';
import 'package:todo_app/utils/contants/constraints.dart';
import 'package:todo_app/widgets/Ui_helper.dart';
import 'package:todo_app/widgets/custom_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController controller = TextEditingController();
  final String userUid = FirebaseAuth.instance.currentUser!.uid;
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    NoteService noteService = NoteService();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CreateNote()),
          );
        },
        backgroundColor: Constraints.buttonColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: Column(
        children: [
          Center(
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      spreadRadius: 1,
                      offset: Offset(0,   1),
                    )
                  ]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 15),
                  UiHelper.customText(
                    text: 'Notepad',
                    color: Constraints.headingText,
                    size: 20,
                    fontWeight: FontWeight.bold,
                  ),

                  UiHelper.customTextField(
                    prefixIcon: Icons.search,
                    hintText: 'Search notes...',
                    controller: controller,
                    keyboardType: TextInputType.text,
                    context: context,
                    onChanged: (value) {
                      searchText = value;
                      setState(() {});
                    },
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 5),
          Expanded(
            child: StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection('Notes')
                  .doc(userUid)
                  .collection('UserNotes')
                  .snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData) {
                  return Center(child: Text('No Notes Found'));
                }
                final List<QueryDocumentSnapshot> notes = snapshot.data!.docs;
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: notes.length,
                  itemBuilder: (context, index) {
                    final title = notes[index]['title'];
                    final description = notes[index]['description'];

                    return Container(
                      margin: EdgeInsets.only(left: 10,right: 10,top: 5,bottom: 5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            spreadRadius: 1,
                            offset: Offset(0,   1),
                          )
                        ]
                      ),
                      child: ListTile(
                        leading: Icon(Icons.sticky_note_2_outlined,color: Constraints.buttonColor,),
                        title: UiHelper.customText(
                          text: title,
                          color: Constraints.bodyText,
                          size: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        subtitle: UiHelper.customText(
                          text: description,
                          color: Constraints.bodyText,
                          size: 10,
                          fontWeight: FontWeight.normal,
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: ()async{
                                Navigator.push(context, MaterialPageRoute(builder: (context) => CreateNote(
                                  initialTitle: title,
                                  initialDescription: description,
                                  noteId: notes[index].id,
                                ),));
                              },
                              icon: Icon(Icons.edit,color: Constraints.buttonColor,),
                            ),
                            IconButton(
                              onPressed: (){
                                showDialog(

                                  context: context,
                                  builder: (context) => CustomDialog(
                                      title: 'Delete Note',
                                      content: 'Are you sure you want to delete this note?',
                                      cancelText: 'Cancel',
                                      confirmText: 'Delete',
                                      onCancel: (){
                                        Navigator.pop(context);
                                      },
                                    onConfirm: () {
                                      noteService.deleteNote(notes[index].id);
                                        Navigator.pop(context);
                                    },));
                              },
                              icon: Icon(Icons.delete_outlined,color: Constraints.buttonColor,),
                            ),
                          ]
                        )
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
