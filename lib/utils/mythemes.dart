import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyThemes {
  static ThemeData lighttheme(BuildContext context) => ThemeData(
    primarySwatch: Colors.pink,
    fontFamily: GoogleFonts.poppins().fontFamily,

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0.0,
      iconTheme: IconThemeData(color: Colors.black),
    ),

  );

  static ThemeData darktheme(BuildContext context)=> ThemeData(
    brightness: Brightness.dark,
  );
}
