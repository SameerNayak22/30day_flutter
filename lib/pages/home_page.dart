import 'package:flutter/material.dart';
import 'package:my_app2/widgets/drawer.dart';

//day-11 learn context and constraints

class HomePage extends StatelessWidget {
  int s = 5;

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sameer Nayak")),

      body: Container(
        child: Stack(
          children: [
            Container(color: Colors.red),

            Positioned(
              top: 20,
              left: 20,
              child: Container(height: 100, width: 100, color: Colors.green),
            ),

            Positioned(bottom: 20, right: 20, child: Text("Hello")),

            Positioned(
              top: 120,
              left: 120,

                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: 500,
                    maxWidth: 500,
                    minHeight: 120,
                    minWidth: 120,
                  ),
                ),

            ),
          ],
        ),
      ),

      drawer: MyDrawer(),
    );
  }
}
