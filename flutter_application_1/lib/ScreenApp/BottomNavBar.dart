import 'package:flutter/material.dart';
import 'package:flutter_application_1/ScreenApp/HomeScreen.dart';
import 'package:flutter_application_1/ScreenApp/TimeScreen.dart';
import 'package:flutter_application_1/ScreenApp/outScreen.dart';
import 'package:flutter_application_1/ScreenApp/quitScree.dart';

class Bottomnavbar extends StatefulWidget {
  const Bottomnavbar({super.key});

  @override
  State<Bottomnavbar> createState() => _BottomnavbarState();
}

class _BottomnavbarState extends State<Bottomnavbar> {
  int currentIndex = 0;

  List<Widget> screen = [HomeScreen(), Timescreen(), Outscreen(), Quitscree()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        unselectedItemColor: Color.fromARGB(255, 0, 0, 0),
        selectedItemColor: Color.fromARGB(255, 0, 0, 0),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, weight: 700),
            activeIcon: DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0xff5A88C6),
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              child: SizedBox(
                width: 45,
                height: 45,
                child: Center(
                  child: Icon(Icons.home_outlined, color: Colors.white),
                ),
              ),
            ),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.schedule_outlined, weight: 700),
            activeIcon: DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0xff5A88C6),
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              child: SizedBox(
                width: 45,
                height: 45,
                child: Center(
                  child: Icon(Icons.schedule_outlined, color: Colors.white),
                ),
              ),
            ),

            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sms_outlined, weight: 700),
            activeIcon: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                color: Color(0xff5A88C6),
              ),
              child: SizedBox(
                height: 45,
                width: 45,
                child: Center(
                  child: Icon(Icons.sms_outlined, color: Colors.white),
                ),
              ),
            ),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle_outlined, weight: 700),
            activeIcon: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                color: Color(0xff5A88C6),
              ),
              child: SizedBox(
                width: 45,

                height: 45,
                child: Center(
                  child: Icon(
                    Icons.account_circle_outlined,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            label: "",
          ),
        ],
      ),
    );
  }
}
