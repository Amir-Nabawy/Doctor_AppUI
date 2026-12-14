


import 'package:flutter/material.dart';

class DataTime extends StatefulWidget {
  const DataTime({super.key});

  @override
  State<DataTime> createState() => _DataTimeState();
}

class _DataTimeState extends State<DataTime> {
  final List<int> day = [
    29,
    30,
    31,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    21,
    22,
    23,
    24,
    25,
    26,
    27,
    28,
    29,
    30,
    1,
    2,
  ];

  final List<String> weekDay = ["M", "T", "W", "T", "F", "S", "S"];
  int days = 4;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text("May", style: TextStyle(fontSize: 20, fontWeight: .w600)),
            Expanded(
              child: Center(
                child: Text(
                  "2023",
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: .w700,
                    color: Color(0xff5A88C6),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 25),
        Row(
          children: weekDay.map((day) {
            return Expanded(
              child: Center(
                child: Text(
                  day,
                  style: TextStyle(fontSize: 20, fontWeight: .w700),
                ),
              ),
            );
          }).toList(),
        ),
        SizedBox(height: 25),

        SizedBox(
          height: 300,
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 10,
              crossAxisSpacing: 0,
              childAspectRatio: 1,
            ),
            itemCount: day.length,
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: index == days ? Color(0xff5A88C6) : Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: IconButton(
                    onPressed: () {
                      setState(() {
                        days = index;
                      });
                    },
                    icon: Text(
                      day[index].toString(),

                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: .w600,
                        color: index == days
                            ? Colors.white
                            : (index == 0 ||
                                  index == 1 ||
                                  index == 2 ||
                                  index == 33 ||
                                  index == 34)
                            ? Colors.grey
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
