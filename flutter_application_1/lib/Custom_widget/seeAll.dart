


import 'package:flutter/material.dart';

class SeeAll extends StatelessWidget {
  const new({super.key , required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
         text,
          style: TextStyle(
            fontSize: 24,
            fontWeight: .w600,
            color: Colors.black,
          ),
        ),
        Text(
          "See All",
          style: TextStyle(fontSize: 16, fontWeight: .w600, color: Colors.grey),
        ),
      ],
    );
  }
}
