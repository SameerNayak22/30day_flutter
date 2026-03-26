import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  int s = 5;

  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: Text("Home"),
        ),

        body: Center(child: Container(child: Text("Bholapan ka Gola $s bar"))),

        drawer: Drawer(),
      ),
    );
  }
}
