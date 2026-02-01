import 'package:flutter/material.dart';
import 'package:todo_app/screens/auth/login_screen.dart';
import 'package:todo_app/screens/bottom_bar/bottomBar.dart';
import 'package:todo_app/screens/home_screen/home_screen.dart';
import 'package:todo_app/services/auth_Service.dart';
import 'package:todo_app/utils/contants/constraints.dart';
import 'package:todo_app/widgets/Ui_helper.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoaded = false;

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
                  text: 'Create Account',
                  color: Constraints.headingText,
                  size: 25,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: UiHelper.customText(
                  text: 'Create an account to start using your Notepad app',
                  color: Constraints.bodyText,
                  size: 16,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 50),

              Center(
                child: UiHelper.customTextField(
                  labelText: 'Name',
                  hintText: "Name",
                  controller: nameController,
                  keyboardType: TextInputType.text,
                  context: context,
                ),
              ),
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
              SizedBox(height: 30),
              Center(
                child:isLoaded?CircularProgressIndicator(): UiHelper.customButton(
                  buttonText: 'Sign up',
                  callBack: ()async{
                    setState(() {
                      isLoaded = true;
                    });
                    await AuthService().createAccount(
                      nameController.text,
                      emailController.text,
                      passwordController.text,
                      context,
                    );
                    setState(() {
                      isLoaded = false;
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
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                child: UiHelper.customText(
                  text: 'Already have an account',
                  color: Constraints.bodyText,
                  size: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 30),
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
