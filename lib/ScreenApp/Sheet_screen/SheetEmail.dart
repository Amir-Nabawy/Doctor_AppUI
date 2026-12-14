import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_widget/AppButtom.dart';
import 'package:flutter_application_1/Custom_widget/Sing_Data.dart';
import 'package:flutter_application_1/Custom_widget/validators.dart';
import 'package:flutter_application_1/ScreenApp/Sheet_screen/SheetCode.dart';

class SheetEmail extends StatefulWidget {
   const SheetEmail({super.key});

  @override
  State<SheetEmail> createState() => _SheetEmailState();
}

class _SheetEmailState extends State<SheetEmail> {
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 430,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 20),
        child: Form(
          key: formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Divider(
                radius: BorderRadius.circular(10),
                thickness: 7,
                color: Colors.grey,
                indent: 100,
                endIndent: 100,
              ),
              SizedBox(height: 50),
              Text(
                "Forgot password",
                style: TextStyle(
                  fontWeight: .w600,
                  fontSize: 22,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 7),
              Text(
                "Enter your email for the verification proccesss,\n we will send 4 digits code to your email.",
                style: TextStyle(fontSize: 14, color: Color(0xff5A88C6)),
              ),
              SizedBox(height: 36),
              SingData(text: 'Email' , validator: validateEmail,),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: InkWell(
                  onTap: () {
                     if( formkey.currentState!.validate()){ 
                    showModalBottomSheet(
                      context: context,
                      builder: (context) => SheetCode(),
                    );
                 } },
                  child: AppButtom(text: "Continue"),
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
