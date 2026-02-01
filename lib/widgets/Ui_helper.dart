import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todo_app/utils/contants/constraints.dart';

class UiHelper {
  static customText({
    required String text,
    required Color color,
    required double size,
    FontWeight? fontWeight,
    TextAlign? textAlign,
  }) {
    return Text(
      text,
      textAlign: textAlign,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(color: color, fontSize: size, fontWeight: fontWeight),
    );
  }

  static customButton({
    required String buttonText,
    required VoidCallback callBack,
    Color? buttonColor,
    Color? textColor,
    FontWeight? fontWeight,
    required double size,
    required BuildContext context,
  }) {
    return SizedBox(
      width: double.infinity,

      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor ?? Theme.of(context).primaryColor,
          padding: EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: callBack,
        child: Text(
          buttonText,
          style: TextStyle(
            color: textColor ?? Colors.white,
            fontSize: size,
            fontWeight: fontWeight,
          ),
        ),
      ),
    );
  }

  static customTextField({
    String? labelText,
    String? hintText,
    required TextEditingController controller,
    bool? obscureText,
    IconData? prefixIcon,
    IconData? suffixIcon,
    required TextInputType keyboardType,
    required BuildContext context,
    Function(String)? onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Constraints.textFieldColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextFormField(
        onChanged: onChanged,
        controller: controller,
        obscureText: obscureText ?? false,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          prefixIcon: prefixIcon != null
              ? Icon(prefixIcon, color: const Color(0xff626262))
              : null,
          contentPadding: EdgeInsets.symmetric(vertical: 17, horizontal: 16),
          enabledBorder: InputBorder.none,
          hintText: hintText,
          labelStyle: GoogleFonts.poppins(
            color: Color(0xff626262),
            fontSize: 16,
          ),

          focusColor: Constraints.borderColor,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

  static imageButton({
    required String imagePath,
    required VoidCallback callBack,
    required BuildContext context,
  }) {
    return InkWell(
      onTap: callBack,
      child: Container(
        height: 40,
        width: 50,
        padding: EdgeInsets.symmetric(vertical: 5, horizontal: 5),
        decoration: BoxDecoration(
          color: Color(0xffECECEC),
          borderRadius: BorderRadius.circular(10),
        ),
        child: SvgPicture.asset(imagePath, fit: BoxFit.scaleDown),
      ),
    );
  }

  static showToast({
    required String message,
    required BuildContext context,
    Color? color,
  }) {
    return Fluttertoast.showToast(
        msg: message,
      textColor: color,
      gravity: ToastGravity.TOP,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.white,
      toastLength: Toast.LENGTH_SHORT,

    );
  }
}
