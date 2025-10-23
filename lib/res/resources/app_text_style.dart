import 'package:flutter/material.dart';

class AppStyles {
  static final AppStyles _instance = AppStyles._internal();
  factory AppStyles() => _instance;
  AppStyles._internal();

  // Base method
  static TextStyle textstyles(
    Color color,
    double fontSize,
    FontWeight fontWeight,
  ) {
    return TextStyle(
      fontFamily: 'Poppins',
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

  // Predefined styles
  TextStyle get onbordrdingsub =>
      textstyles(Colors.black, 16.0, FontWeight.w500);
  TextStyle get loginheading => textstyles(Colors.black, 22.0, FontWeight.w600);
  TextStyle get button => textstyles(Colors.white, 20.0, FontWeight.w600);
  TextStyle get resetmail => textstyles(Colors.black, 20.0, FontWeight.w600);
  TextStyle get resetmailsub => textstyles(Colors.grey, 15.0, FontWeight.w500);
  TextStyle get resetmailbutton =>
      textstyles(Colors.white, 18.0, FontWeight.w500);
  TextStyle get herosub =>
      textstyles(const Color.fromARGB(255, 8, 8, 8), 15.0, FontWeight.w500);
  TextStyle get herosubheading =>
      textstyles(const Color.fromARGB(255, 0, 0, 0), 13.0, FontWeight.w400);
  TextStyle get herohead =>
      textstyles(const Color.fromARGB(255, 0, 0, 0), 20.0, FontWeight.w600);
  TextStyle get bookbutton =>
      textstyles(const Color.fromARGB(255, 249, 249, 249), 13, FontWeight.w500);
  TextStyle get chatheading => textstyles(Colors.black, 24, FontWeight.w600);
}
