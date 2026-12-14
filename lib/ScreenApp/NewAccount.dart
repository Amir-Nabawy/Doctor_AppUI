import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/Custom_widget/AppButtom.dart';
import 'package:flutter_application_1/Custom_widget/Sing_Data.dart';
import 'package:flutter_application_1/Custom_widget/passwor.dart';
import 'package:flutter_application_1/Custom_widget/validators.dart';
import 'package:flutter_application_1/ScreenApp/BottomNavBar.dart';

class NewAccount extends StatelessWidget {
  NewAccount({super.key});

  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 29),
          child: SingleChildScrollView(
            child: Form(
              key: formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "Create New Account",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: .w700,
                        color: Color(0xff5A88C6),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    "Full Name",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: .w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 15),
                  SingData(text: "Enter Your Full Name" ,validator: valuedatename ),

                  SizedBox(height: 15),

                  Text(
                    "Password",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: .w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 15),
                  PassWord(text: "Enter Your Password" ,validator: validateLength,),
                  SizedBox(height: 15),
                  Text(
                    "Email",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: .w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 15),
                  SingData(text: "Enter Your Email" , validator: validateEmail,),
                  SizedBox(height: 15),
                  Text(
                    "Mobile Number",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: .w600,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    height: 60,
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      cursorColor: Color(0xff858585),

                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Color.fromARGB(255, 230, 230, 230),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 175, 175, 175),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 175, 175, 175),
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.red),
                        ),
                        hintText: "Enter Your Phone Number",
                        hintStyle: TextStyle(
                          color: Color(0xff858585),
                          fontSize: 18,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Enter your phone number";
                        }
                        if (value.length != 11) {
                          return "Phone number must be 11 digits";
                        }
                        return null;
                      },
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
                    child: AppButtom(text: "Sign Up"),
                  ),
                  SizedBox(height: 20),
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
                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account?",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .w600,
                          color: Colors.grey,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          "Sign In",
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
