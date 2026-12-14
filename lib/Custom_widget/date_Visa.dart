import 'package:flutter/material.dart';

class DatePayVisa extends StatelessWidget {
  const DatePayVisa({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Colors.grey,

      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(60, 202, 201, 201),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: BorderSide(color: Color.fromARGB(30, 202, 201, 201)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: BorderSide(color: Color.fromARGB(30, 202, 201, 201)),
        ),
        hintText: text,
        hintStyle: TextStyle(fontSize: 18, fontWeight: .w600),
      ),
    );
  }
}
