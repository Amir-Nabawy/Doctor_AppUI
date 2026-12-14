import 'package:flutter/material.dart';

class CountTime extends StatefulWidget {
  const CountTime({
    super.key,
    required this.text1,
    required this.text2,
    required this.text3,
  });
  final String text1;
  final String text2;
  final String text3;

  @override
  State<CountTime> createState() => _CountTimeState();
}

class _CountTimeState extends State<CountTime> {
  int value = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 130,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: value == 0
                ? Color(0xff5A88C6)
                : const Color.fromARGB(255, 224, 223, 223),
          ),
          child: Center(
            child: IconButton(
              onPressed: () {
                setState(() {
                  value = 0;
                });
              },
              icon: Text(
                widget.text1,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: .w500,
                  color: value == 0 ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 10),
        Container(
          width: 130,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: value == 1
                ? Color(0xff5A88C6)
                : const Color.fromARGB(255, 224, 223, 223),
          ),
          child: Center(
            child: IconButton(
              onPressed: () {
                setState(() {
                  value = 1;
                });
              },
              icon: Text(
                widget.text2,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: .w500,
                  color: value == 1 ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 10),
        Container(
          width: 130,
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: value == 2
                ? Color(0xff5A88C6)
                : const Color.fromARGB(255, 224, 223, 223),
          ),
          child: Center(
            child: IconButton(
              onPressed: () {
                setState(() {
                  value = 2;
                });
              },
              icon: Text(
                widget.text3,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: .w500,
                  color: value == 2 ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
