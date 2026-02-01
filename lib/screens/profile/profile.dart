import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:todo_app/screens/auth/login_screen.dart';
import 'package:todo_app/services/auth_Service.dart';
import 'package:todo_app/services/imgbb_service.dart';
import 'package:todo_app/services/note_service.dart';
import 'package:todo_app/utils/contants/constraints.dart';
import 'package:todo_app/widgets/Ui_helper.dart';

class Profile extends StatefulWidget {
  final String? userUid;
  const Profile({super.key, this.userUid});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  File? image;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    UploadImages uploadImages = UploadImages();
    NoteService note = NoteService();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(13.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50),
            Center(
              child: Container(

                margin: EdgeInsets.only(),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 1,
                        spreadRadius: 1,
                        offset: Offset(0, 1),
                      )
                    ]
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 10, right: 10, bottom: 10),
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Center(
                          child: GestureDetector(
                            onTap: () async {
                             final picker =  await uploadImages.pickImage();
                              setState(() {
                                image = picker;
                              });
                              await uploadImages.postImage(image!);
                            },
                            child: CircleAvatar(
                              backgroundImage: image != null
                                  ? FileImage(image!)
                                  : AssetImage(Constraints.profileLogo),
                              radius: 70,
                            ),
                          ),
                        ),

                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.only(left: 10),
              child: UiHelper.customText(
                text: 'Account Information',
                color: Colors.grey,
                size: 14,
              ),
            ),
            Container(
              child: FutureBuilder<Map<String, dynamic>>(
                future: note.getUserProfile(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Text('Error: ${snapshot.error}');
                  }
                  var data = snapshot.data!;
                  final name = data['name'] ?? '';
                  final email = data['email'] ?? '';
                  final timestamp = data['timestamp'] != null
                      ? data['timestamp'].toDate().toString()
                      : '';

                  return Card(
                    color: Colors.white,
                    clipBehavior: Clip.none,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Center(
                          child: ListTile(
                            leading: Icon(
                              Icons.person, color: Constraints.buttonColor,
                              size: 30,),
                            title: UiHelper.customText(
                              text: 'Name',
                              color: Colors.grey,
                              size: 12,
                            ),
                            subtitle: UiHelper.customText(
                              text: name,
                              color: Constraints.bodyText,
                              size: 16,
                            ),
                          ),
                        ),
                        Divider(),
                        Center(
                          child: ListTile(
                            leading: Icon(Icons.mail_outline,
                                color: Constraints.buttonColor),
                            title: UiHelper.customText(
                              text: 'Email',
                              color: Colors.grey,
                              size: 12,
                            ),
                            subtitle: UiHelper.customText(
                              text: email,
                              color: Constraints.bodyText,
                              size: 16,
                            ),
                          ),
                        ),
                        Divider(),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child: ListTile(
                              leading: Icon(Icons.calendar_today,
                                  color: Constraints.buttonColor),
                              title: UiHelper.customText(
                                text: 'Since Member',
                                color: Colors.grey,
                                size: 12,
                              ),
                              subtitle: UiHelper.customText(
                                text: timestamp,
                                color: Constraints.bodyText,
                                size: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 50),
            //log   out    button
            Center(
              child: isLoading
                  ? CircularProgressIndicator(
                backgroundColor: Constraints.splashColor,
              )
                  : UiHelper.customButton(
                buttonText: 'Logout',
                callBack: () async {
                  setState(() {
                    isLoading = true;
                  });
                  if (await hasInternet()) {
                    await AuthService().logOut(context);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LoginScreen(),
                      ),
                    );
                  } else {
                    UiHelper.showToast(
                      message: 'No Internet Connection',
                      context: context,
                    );
                  }
                  setState(() {
                    isLoading = false;
                  });
                },
                size: 18,
                buttonColor: Constraints.buttonColor,
                context: context,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<bool> hasInternet() async {
    try {
      final result = await InternetAddress.lookup('Google.com');
      return result.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
