import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_widget/AppButtom.dart';
import 'package:flutter_application_1/Custom_widget/passwor.dart';
import 'package:flutter_application_1/Custom_widget/validators.dart';
import 'package:flutter_application_1/ScreenApp/Signin.dart';

class NewPassword extends StatefulWidget {
 const  NewPassword({super.key});

  @override
  State<NewPassword> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPassword> {
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 530,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 20),
        child: Form(
          key: formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Divider(
                endIndent: 100,
                indent: 100,
                color: Colors.grey,
                thickness: 7,
                radius: BorderRadius.circular(10),
              ),
              SizedBox(height: 50),
              Text(
                "Reset Password",
                style: TextStyle(
                  fontWeight: .w600,
                  fontSize: 24,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Set the new password for your account so you can login and access all the features.",
                style: TextStyle(fontSize: 14, color: Color(0xff5A88C6)),
              ),
              SizedBox(height: 27),
              PassWord(text: "New Password" ,validator: validateLength,),
              SizedBox(height: 18),
              PassWord(text: "Re-enter Password"  , validator: validateLength,),
              SizedBox(height: 35),
              InkWell(
                onTap: () {
                  if (formkey.currentState!.validate()) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => Signin()),
                      (e) => false,
                    );
                  }
                },
                child: AppButtom(text: "Update Password"),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
