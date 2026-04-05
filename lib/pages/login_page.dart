import 'package:flutter/material.dart';
import 'package:my_app2/utils/routes.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String name = "";
  bool changebtn = false;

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
              "Welcome $name",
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

                    onChanged: (value) {
                      name = value;
                      setState(() {});
                    },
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

                  InkWell(
                    onTap: () async{
                      setState(() {
                        changebtn = true;
                      });

                      await Future.delayed(Duration(seconds:1));
                      Navigator.pushNamed(context, MyRoutes.homeroute);
                    },
                    child: AnimatedContainer(
                      duration: Duration(seconds: 1),
                      height: 50,
                      width: changebtn ? 50 : 150,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        shape: changebtn ? BoxShape.circle : BoxShape.rectangle,

                        //borderRadius: BorderRadius.circular(changebtn?50:8),
                      ),
                      child: changebtn
                          ? Icon(Icons.done, color: Colors.white)
                          : Text(
                              "Login",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                    ),
                  ),

                  /*ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, MyRoutes.homeroute);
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
                  ),*/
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
