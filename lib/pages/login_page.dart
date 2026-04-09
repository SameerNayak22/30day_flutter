import 'package:flutter/material.dart';
import 'package:my_app2/utils/routes.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String name = "";
  bool changebtn = false;
  final _formkey = GlobalKey<FormState>();

  movetohome(BuildContext context) async {
    if (_formkey.currentState!.validate()){
      setState(() {
      changebtn = true;
    });

    await Future.delayed(Duration(seconds: 1));
    await Navigator.pushNamed(context, MyRoutes.homeroute);

    setState(() {
      changebtn = false;
    });
    }
  }

  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Form(
          key: _formkey,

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

                      validator: (value) {
                        if (value== null || value.isEmpty) {
                          return "Username cannnot be empty";
                        }
                      },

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

                      validator: (value) {
                        if(value == null){
                          return "Password cannot be empty";
                        }

                        if(value.length < 6){
                          return "Password must be atleast 6 characters";
                        }
                      },
                    ),

                    SizedBox(height: 80),

                    Material(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(changebtn ? 50 : 8),

                      child: InkWell(
                        onTap: () => movetohome(context),
                        child: AnimatedContainer(
                          duration: Duration(seconds: 1),
                          height: 50,
                          width: changebtn ? 50 : 150,
                          alignment: Alignment.center,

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
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
