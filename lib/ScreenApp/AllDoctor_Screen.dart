import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_widget/Cartdoctor.dart';
import 'package:flutter_application_1/Custom_widget/Search_custom.dart';
import 'package:flutter_application_1/Custom_widget/titlecenter.dart';

class AllDoctor extends StatelessWidget {
  const AllDoctor({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 24),
          child: Column(
            children: [
              TitileCenter(text: "All Doctors"),
              SizedBox(height: 25),
              SearchDoctor(),
              SizedBox(height: 30),

              Expanded(
                child: ListView(
                  children: [
                    CartDoctor(
                      nameDR: "Dr.Pankaj",
                      text: "Jorem ipsum dolor, consectetur adipiscing elit. Nunc v libero et",
                      color: Color.fromARGB(90, 82, 122, 143),
                      image: "assets/doctorman.png",
                      icon: Icons.favorite_border_outlined,
                    ),
                    SizedBox(height: 25),
                    CartDoctor(
                      nameDR: "Dr.Salma Mahmoud",
                      text: "Cosmetic dentistry, teeth cleaning & root care",
                      color: Color.fromARGB(90, 196, 219, 232),
                      image:
                          "assets/4a97a3afc8fb5f50ab23e06d36b61a6deaae704f.png",
                      icon: Icons.favorite,
                    ),
                    SizedBox(height: 25),
                    CartDoctor(
                      nameDR: "Dr.Magdy Mansour",
                      text: "Joint pain, sports injuries & spine follow-up",
                      color: Color.fromARGB(90, 196, 219, 232),
                      image:
                          "assets/eaaf29c8f640adf2851a0f70b1399dcfbe75f1a0.png",
                      icon: Icons.favorite_border_outlined,
                    ),
                    SizedBox(height: 25),
                    CartDoctor(
                      nameDR: "Dr.Tarek Adel",
                      text: "Skin care, allergy treatment & laser consults",
                      color: Color.fromARGB(90, 196, 219, 232),
                      image:
                          "assets/Gemini_Generated_Image_7scgbu7scgbu7scg.png",
                      icon: Icons.favorite_border_outlined,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
