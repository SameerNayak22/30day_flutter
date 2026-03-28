import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: Column(
        children: [
          Image.asset("assets/images/login_img.png", fit: BoxFit.scaleDown),

          SizedBox(
            height: 50,
            child: Text(
              "hbsefbjbjesdz",
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Text(
            "Login your account",
            style: TextStyle(
              fontSize: 22,
              color: Colors.purple,
              fontWeight: FontWeight.bold,
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(vertical: 20, horizontal: 40),

            child: Column(
              children: [
                TextFormField(
                  decoration: InputDecoration(
                    hintText: "Enter username",
                    labelText: "Username",
                  ),
                ),

                SizedBox(height: 40),

                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Enter password",
                    labelText: "Password",
                  ),
                ),

                SizedBox(height: 40),

                ElevatedButton(
                  onPressed: () {
                    print("hi sameer");
                  },
                  child: Text("Login"),
                  
                ),
              ],
            ),
          ),
        ],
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
