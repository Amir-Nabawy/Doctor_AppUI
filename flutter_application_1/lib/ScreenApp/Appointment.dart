import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_widget/AppButtom.dart';
import 'package:flutter_application_1/Custom_widget/countTime.dart';
import 'package:flutter_application_1/Custom_widget/seeAll.dart';
import 'package:flutter_application_1/Custom_widget/titlecenter.dart';
import 'package:flutter_application_1/ScreenApp/TimeScreen.dart';

class Appointment extends StatelessWidget {
  const Appointment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TitileCenter(text: "Appointment"),
              SizedBox(height: 25),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: const Color.fromARGB(255, 243, 242, 242),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(15),
                      child: Image.asset(
                        "assets/doctorman.png",
                        width: 130,
                        height: 130,
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 9.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  "Dr.Pankaj",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: .w700,
                                    color: Colors.black,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(width: 15),
                              Image.asset(
                                "assets/Gemini_Generated_Image_s1lemrs1lemrs1le.png",
                                width: 30,
                              ),
                              SizedBox(width: 10),
                              Image.asset(
                                "assets/Gemini_Generated_Image_v5x7kfv5x7kfv5x7.png",
                                width: 30,
                              ),
                            ],
                          ),
                          SizedBox(height: 5),

                          Text(
                            "Denteeth",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: .w700,
                              color: Color(0xff5A88C6),
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            "\$120.00",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: .w700,
                              color: Color(0xff5A88C6),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),

              Text(
                "Details",
                style: TextStyle(fontSize: 22, fontWeight: .w600),
              ),
              SizedBox(height: 15),
              Text(
                "Worem ipsum dolor sit amet, consectetur adipiscing elit. Nunc vulputate libero et velit interdum, ac aliquet odio mattis. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Curabitur tempus urna at turpis condimentum lobortis. Ut commodo",
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
              SizedBox(height: 40),
              SeeAll(text: "Working Hours"),
              SizedBox(height: 15),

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
              SizedBox(height: 20),
              SeeAll(text: "Date"),
              SizedBox(height: 15),
              SizedBox(
                height: 50,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (context, index) => SizedBox(width: 1),
                  itemCount: 1,
                  itemBuilder: (context, index) =>
                      CountTime(text1: "Sun 4", text2: "Mon 5", text3: "Tue 6"),
                ),
              ),
              SizedBox(height: 90),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Timescreen()),
                  );
                },
                child: AppButtom(text: "Book an Appointment"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
