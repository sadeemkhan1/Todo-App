import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_app/screens/auth/login_screen.dart';
import 'package:todo_app/screens/bottom_bar/bottomBar.dart';
import 'package:todo_app/utils/contants/constraints.dart';
import 'package:todo_app/widgets/Ui_helper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      final _auth = FirebaseAuth.instance;
      if (_auth.currentUser == null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => BottomBar()),
        );
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constraints.splashColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: SvgPicture.asset(
              Constraints.splashLogo,
              height: MediaQuery.sizeOf(context).height * 0.15,
            ),
          ),
          Center(
            child: UiHelper.customText(
              text: 'Notepad',
              color: Colors.white,
              size: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Center(
            child: UiHelper.customText(
              text: 'Your Digital Notebook',
              color: Colors.white,
              size: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
