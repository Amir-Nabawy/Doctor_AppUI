import 'package:flutter/material.dart';

class TitileCenter extends StatelessWidget {
  const TitileCenter({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios, fontWeight: .w600),
        ),
        Expanded(
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 26,
                fontWeight: .w700,
                color: Color(0xff5A88C6),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
