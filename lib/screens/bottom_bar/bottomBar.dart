import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/screens/create_note/create_note.dart';
import 'package:todo_app/screens/home_screen/home_screen.dart';
import 'package:todo_app/screens/profile/profile.dart';
import 'package:todo_app/screens/setting/setting.dart';
import 'package:todo_app/utils/contants/constraints.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int currentIndex = 0;
  List<Widget> pages=[
    HomeScreen(),
    CreateNote(),
    Setting(),
    Profile(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Theme(data: Theme.of(context).copyWith(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ) ,
        child: BottomNavigationBar(items: [
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.home),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.sticky_note_2_outlined),label: "New Note"),
          BottomNavigationBarItem(icon: Icon(Icons.settings),label: "Setting"),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.person),label: "Profile"),
        ],
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Constraints.buttonColor,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          currentIndex: currentIndex,
          backgroundColor: Colors.white,
          unselectedLabelStyle: TextStyle(
            fontSize: 12,
          ),
          selectedLabelStyle: TextStyle(
            fontSize: 12,
          ),
          onTap: (index){
            setState(() {
              currentIndex=index;
            });
          },
        ),),
      body: IndexedStack(
        index: currentIndex,
        children: pages,
      ),
    );
  }
}
