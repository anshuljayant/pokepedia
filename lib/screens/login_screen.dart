import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';
import 'package:pokepedia_v1/screens/registration_screen.dart';

import '../widgets/button.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  final formkey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool obscureText = true;

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: SafeArea(
        child: Form(
          key: formkey,
          child: Column(
            children: [
              Center(
                child: Container(
                  height: 200,
                  width: 250,
                  child: Lottie.asset('assets/animations/lottie1.json'),
                ),
              ),

              SizedBox(height: 10),

              Center(
                child: Text(
                  "Log In",
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: Colors.yellow,
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Enter valid Email & password to login",
                  style: TextStyle(fontSize: 15, color: Colors.white),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(15.0),
                child: TextFormField(
                  controller: emailController,
                  decoration: InputDecoration(
                    hintText: 'Email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.yellow),
                    ),

                    prefixIcon: Icon(Icons.email_outlined, color: Colors.black),
                    suffixIcon: emailController.text.isEmpty
                        ? Container(width: 0)
                        : IconButton(
                            onPressed: () {
                              emailController.clear();
                            },
                            icon: Icon(Icons.close, color: Colors.black),
                          ),
                  ),
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: [AutofillHints.email],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(15.0),
                child: TextFormField(
                  obscureText: true,
                  obscuringCharacter: '*',
                  controller: passwordController,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: Colors.yellow),
                    ),
                    prefixIcon: Icon(Icons.key, color: Colors.black),
                    suffixIcon: passwordController.text.isEmpty
                        ? Container(width: 0)
                        : GestureDetector(
                            child: Icon(
                              Icons.remove_red_eye,
                              color: Colors.black,
                            ),
                          ),
                  ),
                ),
              ),

              // Padding(
              //   padding: const EdgeInsets.all(10.0),
              //   child: Container(
              //     height: 50,
              //     width: 200,
              //     decoration: BoxDecoration(
              //       color: Colors.teal[300],
              //       borderRadius: BorderRadius.circular(20),
              //     ),
              //     child: Center(
              //       child: Text(
              //         "Login",
              //         style: TextStyle(
              //           fontWeight: FontWeight.bold,
              //           fontSize: 20,
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: LoadingAnimatedButton(
                  child: Text(
                    "Login",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  onTap: () {
                    loginUser();
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: TextStyle(fontSize: 15, color: Colors.white),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => RegistrationScreen()),
                      );
                    },
                    child: Text(
                      " Sign Up !",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.yellow,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void loginUser() {
    if (passwordController.text == "") {
      Fluttertoast.showToast(
        msg: "Enter Password!",
        backgroundColor: Colors.red,
      );
    } else {
      String email = emailController.text;
      String password = passwordController.text;
      FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password)
          .then((value) {
            Navigator.pushReplacement(
              context,
              (MaterialPageRoute(builder: (_) => HomeScreen())),
            );
          })
          .catchError((e) {
            Fluttertoast.showToast(
              msg: e!.message,
              backgroundColor: Colors.red,
            );
          });
    }
  }
}
