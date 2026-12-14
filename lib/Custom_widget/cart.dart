import 'package:flutter/material.dart';

class Cart extends StatelessWidget {
  const Cart({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Color(0xff5A88C6),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 25),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 20,
            fontWeight: .w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
