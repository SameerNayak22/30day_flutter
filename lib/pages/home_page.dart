import 'package:flutter/material.dart';
import 'package:my_app2/widgets/drawer.dart';

class HomePage extends StatelessWidget {
  int s = 5;

  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          //backgroundColor: Colors.orange,
          title: Text("Sameer Nayak"),
        ),

        body: Center(child: Container(child: Text("Sameer ki app"))),

        drawer: MyDrawer(),
      );
  }

}
