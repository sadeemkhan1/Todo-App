import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/screens/bottom_bar/bottomBar.dart';
import 'package:todo_app/utils/contants/constraints.dart';
import 'package:todo_app/widgets/Ui_helper.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final database = FirebaseFirestore.instance;
  Future createAccount(
    String name,
    String email,
    String password,
    BuildContext context,
  ) async {
    try {
      await _auth
          .createUserWithEmailAndPassword(email: email, password: password)
          .then((onValue) async {
            String uid = onValue.user!.uid;
            await database.collection('Users').doc(uid).set({
              'name': name,
              'email': email,
              'uid': uid,
              'timestamp': DateTime.now(),
            });
            Navigator.push(context, MaterialPageRoute(builder: (context) => BottomBar(),));
            UiHelper.showToast(
              message: 'Successfully Created Account',
              context: context,
              color: Constraints.headingText,
            );
          });
    } on FirebaseAuthException catch (e) {
      if(e.code == 'weak-password'){
        UiHelper.showToast(
          message: 'The password provided is too weak.',
          context: context,
          color: Colors.red,
        );

      }else if(e.code == 'email-already-in-use'){
        UiHelper.showToast(
          message: 'The account already exists for that email.',
          context: context,
          color: Colors.red,
        );
      }else{
        UiHelper.showToast(
          message: e.message.toString(),
          context: context,
          color: Colors.red,
        );
      }
    }finally{}
  }
  Future logIn(
      String email,
      String password,
      BuildContext context,
      )async{
    try{
      await _auth.signInWithEmailAndPassword(
          email: email, password: password
      ).then((Value){
        Navigator.push(context, MaterialPageRoute(builder: (context) => BottomBar(),));
        UiHelper.showToast(
          message: 'Successfully Logged In',
          context: context,
          color: Constraints.headingText,
        );
      });
    }on FirebaseAuthException catch(e){
      if(e.code == 'user-not-found'){
        UiHelper.showToast(
          message: 'No user found for that email.',
          context: context,
          color: Colors.red,
        );
      }else if(e.code == 'wrong-password') {
        UiHelper.showToast(
          message: 'Wrong password',
          context: context,
          color: Colors.red,
        );
      }if(e.code == 'email-already-in-use'){
        UiHelper.showToast(
          message: 'The account already exists for that email.',
          context: context,
          color: Colors.red,
        );
      }
      else{
        return e.message;
      }
    }finally{}
  }
  Future logOut(BuildContext context)async{
    try{
      await _auth.signOut().then((logOut){
        UiHelper.showToast(
          message: 'Successfully Logged Out',
          context: context,
          color: Constraints.headingText,
        );
      });
    }on FirebaseAuthException catch(e){}
  }
}
