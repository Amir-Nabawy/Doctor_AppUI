
  
   
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_widget/validators.dart';

class SingDataName extends StatelessWidget {
  const SingDataName({super.key, required this.text, });
  final String text;
  
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator : valuedatename ,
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
      ),

      
    );
  }
}
