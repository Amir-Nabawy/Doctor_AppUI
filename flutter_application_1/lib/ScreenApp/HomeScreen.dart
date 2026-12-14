import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_widget/Cartdoctor.dart';
import 'package:flutter_application_1/Custom_widget/Search_custom.dart';
import 'package:flutter_application_1/Custom_widget/Slider.dart';
import 'package:flutter_application_1/Custom_widget/cart.dart';
import 'package:flutter_application_1/Custom_widget/seeAll.dart';
import 'package:flutter_application_1/ScreenApp/AllDoctor_Screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 26),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 30),
                Row(
                  children: [
                    Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(40),
                          child: Image.asset(
                            "assets/imageperson.jpg",
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hi,Welcome Back,",
                            style: TextStyle(
                              color: Color(0xff858585),
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            "Pankaj Sharma",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: .w600,
                              color: Colors.black,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Stack(
                      alignment: Alignment.topRight,
                      children: [
                        Icon(Icons.notifications_outlined, size: 40),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 6,
                          ),
                          child: Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(17),
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 30),
                SearchDoctor(),
                SizedBox(height: 30),
                SilderDocter(),
                SizedBox(height: 20),
                SeeAll(text: "Categories"),
                SizedBox(height: 20),

                SizedBox(
                  height: 80,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (context, index) => SizedBox(width: 10),
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      String text = "";
                      if (index == 0) {
                        text = "denteeth";
                      }
                      if (index == 1) {
                        text = "Theripist";
                      }
                      if (index == 2) {
                        text = "surgeon";
                      }

                      return Cart(text: text);
                    },
                  ),
                ),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "All Doctors",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: .w600,
                        color: Colors.black,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AllDoctor()),
                        );
                      },
                      child: Text(
                        "See All",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .w600,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 25),
                CartDoctor(
                  nameDR: "Dr.Pankaj",
                  text: "Jorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et",
                  color: Color.fromARGB(90, 82, 122, 143),
                  image: "assets/doctorman.png",
                  icon: Icons.favorite_border_outlined,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
