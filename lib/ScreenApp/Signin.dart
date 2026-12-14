import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_widget/AppButtom.dart';
import 'package:flutter_application_1/Custom_widget/Sing_Data.dart';
import 'package:flutter_application_1/Custom_widget/passwor.dart';
import 'package:flutter_application_1/Custom_widget/validators.dart';
import 'package:flutter_application_1/ScreenApp/BottomNavBar.dart';
import 'package:flutter_application_1/ScreenApp/NewAccount.dart';
import 'package:flutter_application_1/ScreenApp/Sheet_screen/SheetEmail.dart';

class Signin extends StatelessWidget {
  Signin({super.key});

  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: SingleChildScrollView(
            child: Form(
              key: formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 29),
                  Center(
                    child: Text(
                      "Welcome",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: .w700,
                        color: Color(0xff5A88C6),
                      ),
                    ),
                  ),
                  SizedBox(height: 42),
                  Text(
                    "Sign In",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: .w700,
                      color: Color(0xff000000),
                    ),
                  ),
                  SizedBox(height: 25),
                  Text(
                    "Korem ipsum dolor sit amet, consectetur adipiscing elit.",
                    style: TextStyle(fontSize: 18, color: Color(0xff858585)),
                  ),
                  SizedBox(height: 62),
                  Text(
                    "Sign In",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: .w600,
                      color: Color(0xff000000),
                    ),
                  ),
                  SizedBox(height: 18),

                  SingData(text: "Enter Your Email" , validator: validateEmail),
                  SizedBox(height: 25),
                  Text(
                    "Password",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: .w600,
                      color: Color(0xff000000),
                    ),
                  ),
                  SizedBox(height: 18),

                  PassWord(text: "Enter Your Password" , validator: validateLength,),
                  SizedBox(height: 14),
                  Align(
                    alignment: Alignment.bottomRight,

                    child: InkWell(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) => SheetEmail(),
                        );
                      },
                      child: Text(
                        "Forget Password",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .w600,
                          color: Color(0xff000000),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 50),
                  InkWell(
                    onTap: () {
                      if (formkey.currentState!.validate()) {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => Bottomnavbar()),
                          (e) => false,
                        );
                      }
                    },
                    child: AppButtom(text: "Sign In"),
                  ),
                  SizedBox(height: 29),
                  Center(
                    child: Text(
                      "OR",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: .w800,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Color(0xffD2EBE7)),
                          // color: Color.fromARGB(255, 217, 223, 222),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset("assets/facebook.png"),
                        ),
                      ),
                      SizedBox(width: 30),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Color(0xffD2EBE7)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Image.asset("assets/google.png"),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don’t have an account?",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .w600,
                          color: Colors.grey,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NewAccount(),
                            ),
                          );
                        },
                        child: Text(
                          "Sign Up",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: .w600,
                            color: Color(0xff5A88C6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
