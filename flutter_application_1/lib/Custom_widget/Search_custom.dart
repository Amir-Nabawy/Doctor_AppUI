import 'package:flutter/material.dart';

class SearchDoctor extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Colors.grey,
      decoration: InputDecoration(
        filled: true,
        fillColor: Color.fromARGB(217, 227, 227, 226),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color.fromARGB(217, 200, 200, 198)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Color.fromARGB(217, 200, 200, 198)),
        ),
        prefixIcon: Icon(Icons.search, color: Color(0xff858585)),
        hintText: "Search a Doctor",
        hintStyle: TextStyle(color: Color(0xff858585), fontSize: 18),
        suffixIcon: Icon(Icons.mic_none_outlined, color: Color(0xff858585)),
      ),
    );
  }
}
