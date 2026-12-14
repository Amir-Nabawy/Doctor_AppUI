import 'package:flutter/material.dart';

class PassWord extends StatelessWidget {
  const new({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: true,
      cursorColor: Color(0xff858585),

      decoration: InputDecoration(
        filled: true,
        fillColor: Color.fromARGB(255, 230, 230, 230),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color.fromARGB(255, 175, 175, 175)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color.fromARGB(255, 175, 175, 175)),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.red),
        ),

        hintText: text,
        hintStyle: TextStyle(color: Color(0xff858585), fontSize: 18),
        suffixIcon: Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: Icon(Icons.visibility_off_outlined, color: Color(0xff5A88C6)),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please enter your password";
        }
        if (value.length < 8 || value.length > 25) {
          return "Please enter a value between 8 and 25 characters";
        }

        return null;
      },
    );
  }
}
