import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' hide Constraints;
import 'package:todo_app/screens/auth/signup_screen.dart';
import 'package:todo_app/screens/bottom_bar/bottomBar.dart';
import 'package:todo_app/screens/home_screen/home_screen.dart';
import 'package:todo_app/services/auth_Service.dart';
import 'package:todo_app/widgets/Ui_helper.dart';
import 'package:todo_app/utils/contants/constraints.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 50),
              Center(
                child: UiHelper.customText(
                  text: 'Login here',
                  color: Constraints.headingText,
                  size: 25,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: UiHelper.customText(
                  text: 'Welcome back you’ve\nbeen missed!',
                  color: Constraints.bodyText,
                  size: 16,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 50),
              Center(
                child: UiHelper.customTextField(
                  labelText: 'Email',
                  hintText: "Email",
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  context: context,
                ),
              ),
              Center(
                child: UiHelper.customTextField(
                  labelText: 'Password',
                  hintText: "Password",
                  controller: passwordController,
                  obscureText: true,
                  keyboardType: TextInputType.emailAddress,
                  context: context,
                ),
              ),
              SizedBox(height: 5),
              Align(
                alignment: Alignment.centerRight,
                child: UiHelper.customText(
                  text: 'Forgot your password?',
                  color: Constraints.headingText,
                  size: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 30),
              Center(
                child:isLoading?CircularProgressIndicator(): UiHelper.customButton(
                  buttonText: 'Sign in',
                  callBack: ()async{
                    setState(() {
                      isLoading = true;
                    });
                    await AuthService().logIn(
                      emailController.text,
                      passwordController.text,
                      context,
                    );
                    setState(() {
                      isLoading = false;
                    });
                  },
                  buttonColor: Constraints.buttonColor,
                  context: context,
                  size: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 30),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignupScreen()),
                  );
                },
                child: UiHelper.customText(
                  text: 'Create new account',
                  color: Constraints.bodyText,
                  size: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 50),
              UiHelper.customText(
                text: 'Or continue with',
                color: Constraints.headingText,
                size: 14,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UiHelper.imageButton(
                    imagePath: "assets/images/googleIcon.svg",
                    callBack: () {},
                    context: context,
                  ),
                  SizedBox(width: 5),
                  UiHelper.imageButton(
                    imagePath: "assets/images/facebookIcon.svg",
                    callBack: () {},
                    context: context,
                  ),
                  SizedBox(width: 5),
                  UiHelper.imageButton(
                    imagePath: "assets/images/appleIcon.svg",
                    callBack: () {},
                    context: context,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
