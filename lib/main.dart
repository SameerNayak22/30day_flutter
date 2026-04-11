import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_app2/pages/home_page.dart';
import 'package:my_app2/pages/login_page.dart';
import 'package:my_app2/utils/routes.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  //const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.light,

      theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: GoogleFonts.poppins().fontFamily,
      ),

      darkTheme: ThemeData(brightness: Brightness.dark),

debugShowCheckedModeBanner: false,

      initialRoute: MyRoutes.homeroute,

      routes: {
        MyRoutes.homeroute:(context)=>HomePage(),
        MyRoutes.loginroute:(context)=>LoginPage(),
      },


    );
  }
}
