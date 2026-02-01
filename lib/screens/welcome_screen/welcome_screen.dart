import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:todo_app/screens/auth/login_screen.dart';
import 'package:todo_app/utils/contants/constraints.dart';
import 'package:todo_app/widgets/Ui_helper.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 70),
            Center(
              child: SvgPicture.asset(
                Constraints.mainImage,
                width: MediaQuery.sizeOf(context).width * 0.8,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: UiHelper.customText(
                text: 'Every idea matters.\nTurn it into action.',
                color: Constraints.headingText,
                size: 31,
                fontWeight: FontWeight.bold,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: UiHelper.customText(
                text:
                    'Start your journey! 🚀 Pick a career.\nAdd it to your list.Learn. Grow. Achieve.',
                color: Constraints.bodyText,
                size: 14,
                textAlign: TextAlign.center,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 60),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 0.4,
                    height: MediaQuery.sizeOf(context).height * 0.11,
                    decoration: BoxDecoration(
                      color: Constraints.buttonColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: UiHelper.customText(
                        text: 'Login',
                        color: Colors.white,
                        size: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                Container(
                  width: MediaQuery.sizeOf(context).width * 0.38,
                  height: MediaQuery.sizeOf(context).height * 0.11,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: UiHelper.customText(
                      text: 'Register',
                      color: Colors.black,
                      size: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
