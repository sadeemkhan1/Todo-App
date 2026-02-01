import 'package:flutter/material.dart';
import 'package:todo_app/utils/contants/constraints.dart';
import 'package:todo_app/widgets/Ui_helper.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  bool isSwitched = false;
  bool isLock = false;
  bool isNotification = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: UiHelper.customText(
          text: 'Settings',
          color: Constraints.headingText,
          size: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10),
                child: UiHelper.customText(
                  text: 'Appearance',
                  color: Colors.grey,
                  size: 12,
                ),
              ),
              SizedBox(height: 5),
              Card(
                color: Colors.white,
                child: Column(
                  children: [
                    _buildSettings(
                      title: 'Theme',
                      subtitle: 'Light mode',
                      trailing: Icon(Icons.arrow_forward_ios_sharp),
                      icon: Icons.settings_input_svideo_outlined,
                      onTap: () {},
                    ),
                    Divider(),
                    _buildSettings(
                      title: 'Font Size',
                      subtitle: 'Medium',
                      trailing: Icon(Icons.arrow_forward_ios_sharp),
                      icon: Icons.text_fields,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.only(left: 10),
                child: UiHelper.customText(
                  text: 'Notifications',
                  color: Colors.grey,
                  size: 12,
                ),
              ),
              SizedBox(height: 5),
              Card(
                color: Colors.white,
                child: Column(
                  children: [
                    _buildSettings(
                      title: 'Push Notification',
                      trailing: Transform.scale(
                        scale: 0.8,
                        child: Switch(
                          trackOutlineColor: MaterialStateProperty.all(Colors.transparent),
                          thumbColor: MaterialStateProperty.all(Colors.white),
                          activeColor: Colors.black,
                          hoverColor: Colors.black,
                          trackColor: MaterialStateProperty.resolveWith<Color?>(
                                (Set<MaterialState> states) {
                              if (states.contains(MaterialState.selected)) {
                                return Colors.black; // Track is black when ON
                              }
                              return Color(0xffcbced4); // Track is grey when OFF
                            },
                          ),
                          value: isNotification,
                          onChanged: (value) {
                            setState(() {
                              isNotification = value;
                            });
                          },
                        ),
                      ),
                      icon: Icons.notifications_none,
                      onTap: () {},
                    ),
                    Divider(),
                    _buildSettings(
                      title: 'Reminder Alerts',
                      trailing: Transform.scale(
                        scale: 0.8,
                        child: Switch(
                          trackOutlineColor: MaterialStateProperty.all(Colors.transparent),
                          thumbColor: MaterialStateProperty.all(Colors.white),
                          activeColor: Colors.black,
                          hoverColor: Colors.black,
                          trackColor: MaterialStateProperty.resolveWith<Color?>(
                                (Set<MaterialState> states) {
                              if (states.contains(MaterialState.selected)) {
                                return Colors.black; // Track is black when ON
                              }
                              return Color(0xffcbced4); // Track is grey when OFF
                            },
                          ),
                          value: isSwitched,
                          onChanged: (value) {
                            setState(() {
                              isSwitched = value;
                            });
                          },
                        ),
                      ),
                      icon: Icons.text_fields,
                      onTap: () {},
                    ),
                  ],
                ),
              ),SizedBox(height: 20),

              Padding(
                padding: EdgeInsets.only(left: 10),
                child: UiHelper.customText(
                  text: 'Data & Privacy',
                  color: Colors.grey,
                  size: 12,
                ),
              ),
              SizedBox(height: 5),
              SizedBox(height: 20),
              Card(
                color: Colors.white,
                child: Column(
                  children: [
                    _buildSettings(
                      title: 'App Lock',
                      trailing: Transform.scale(
                        scale: 0.8,
                        child: Switch(
                          trackOutlineColor: MaterialStateProperty.all(Colors.transparent),
                          thumbColor: MaterialStateProperty.all(Colors.white),
                          activeColor: Colors.black,
                          hoverColor: Colors.black,
                          trackColor: MaterialStateProperty.resolveWith<Color?>(
                                (Set<MaterialState> states) {
                              if (states.contains(MaterialState.selected)) {
                                return Colors.black; // Track is black when ON
                              }
                              return Color(0xffcbced4); // Track is grey when OFF
                            },
                          ),
                          value: isNotification,
                          onChanged: (value) {
                            setState(() {
                              isNotification = value;
                            });
                          },
                        ),
                      ),
                      icon: Icons.lock_outline,
                      onTap: () {},
                    ),
                    Divider(),
                    _buildSettings(
                      title: 'Backup & Restore',
                      trailing: Icon(Icons.arrow_forward_ios_sharp),
                      subtitle: 'Auto backup enabled',
                      icon: Icons.file_download_outlined,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 10),
                child: UiHelper.customText(
                  text: 'Support',
                  color: Colors.grey,
                  size: 12,
                ),
              ),
              SizedBox(height: 5),
              Card(
                color: Colors.white,
                child: Column(
                  children: [
                    _buildSettings(
                      title: 'Help & FAQ',
                      trailing: Transform.scale(
                        scale: 0.8,
                        child: Icon(Icons.arrow_forward_ios_sharp)
                      ),
                      icon: Icons.help_outline,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettings({
    required String title,
    String? subtitle,
    required IconData icon,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    final bool hasSubtitle = subtitle != null && subtitle.isNotEmpty;
    return ListTile(
      leading: Icon(icon, size: 30, color: Constraints.buttonColor),
      title: UiHelper.customText(
        text: title,
        color: Constraints.headingText,
        size: 16,
      ),
      subtitle: hasSubtitle
          ? UiHelper.customText(text: subtitle, color: Colors.grey, size: 12)
          : null,
      trailing: trailing,
      iconColor: Constraints.buttonColor,
      onTap: onTap,
    );
  }
}
