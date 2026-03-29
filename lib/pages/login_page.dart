import 'package:flutter/material.dart';
import 'package:my_app2/utils/routes.dart';

class LoginPage extends StatelessWidget {
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 40),

            Image.asset("assets/images/login_img.png", fit: BoxFit.cover),

            SizedBox(height: 10),

            Text(
              "Login your account",
              style: TextStyle(
                fontSize: 22,
                color: Colors.purple,
                fontWeight: FontWeight.bold,
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),

              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "Enter username",
                      labelText: "Username",
                    ),
                  ),

                  SizedBox(height: 10),

                  TextFormField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Enter password",
                      labelText: "Password",
                    ),
                  ),

                  SizedBox(height: 80),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context,MyRoutes.homeroute);
                    },
                    child: Text("Login"),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purpleAccent,
                      foregroundColor: Colors.white,
                      minimumSize: Size(150, 50),
                      textStyle: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/*class LoginPage extends StatelessWidget {
  Widget build(BuildContext context) {
    return Material(
      child: Column(children: [Image.asset("assets/images/login_img.png")]),
    );
  }
}*/
