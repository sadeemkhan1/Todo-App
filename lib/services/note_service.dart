import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/screens/bottom_bar/bottomBar.dart';

class NoteService {
  final fireStore = FirebaseFirestore.instance;
  final String userUid = FirebaseAuth.instance.currentUser!.uid;

  Future<void> createUpdateNote(
    String title,
    String description,
    String? noteId,
    BuildContext context,
  ) async {
    try {
      String uid =
          noteId ?? fireStore.collection('Notes').doc().id;
      await fireStore
          .collection('Notes')
          .doc(userUid)
          .collection('UserNotes')
          .doc(uid)
          .set({
            'title': title,
            'description': description,
            'timestamp': FieldValue.serverTimestamp(),
            "uid": uid,
          }, SetOptions(merge: true));
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => BottomBar()),
      );
    } catch (e) {
      print(e);
    }
  }

  Future<void> deleteNote(String noteId) async {
    try {
      await fireStore
          .collection('Notes')
          .doc(userUid)
          .collection('UserNotes')
          .doc(noteId)
          .delete();
    } on FirebaseException catch (e) {}
  }

  Future<Map<String, dynamic>> getUserProfile()async{
    try{
      DocumentSnapshot snapshot = await fireStore.collection('Users').doc(userUid).get();
      if(snapshot.exists && snapshot.data() != null) {
        return snapshot.data() as Map<String, dynamic>;
      }else{
        return {};
      }
    }on FirebaseException catch(e){
      debugPrint(e.toString());
      return {};
    }
  }

}
