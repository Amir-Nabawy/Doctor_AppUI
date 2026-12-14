import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_widget/AppButtom.dart';
import 'package:flutter_application_1/Custom_widget/Data_time.dart';
import 'package:flutter_application_1/Custom_widget/countTime.dart';
import 'package:flutter_application_1/Custom_widget/seeAll.dart';
import 'package:flutter_application_1/Custom_widget/titlecenter.dart';
import 'package:flutter_application_1/ScreenApp/payment.dart';

class Timescreen extends StatelessWidget {
  const Timescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 25),
          child: SingleChildScrollView(
            child: Column(
              children: [
                TitileCenter(text: "Select Date And Time"),
                SizedBox(height: 50),
                DataTime(),
                SizedBox(height: 30),
                SeeAll(text: "Available Time Slot"),
                SizedBox(height: 40),
                SizedBox(
                  height: 50,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (context, index) => SizedBox(width: 1),
                    itemCount: 1,
                    itemBuilder: (context, index) => CountTime(
                      text1: "10.00 AM",
                      text2: "11.00 AM",
                      text3: "12.00 PM",
                    ),
                  ),
                ),
                SizedBox(height: 60),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Payment()),
                    );
                  },
                  child: AppButtom(text: "Set Appointment"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
