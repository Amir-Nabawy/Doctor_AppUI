import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SilderDocter extends StatefulWidget {
  const SilderDocter({super.key});

  @override
  State<SilderDocter> createState() => _SilderDocterState();
}

int active = 0;

class _SilderDocterState extends State<SilderDocter> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            onPageChanged: (index, reason) {
              setState(() {
                active = index;
              });
            },
            height: 170.0,
            autoPlay: true,
            autoPlayAnimationDuration: const Duration(seconds: 2),
            viewportFraction: 1,
          ),
          items: image.map((i) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: Image.asset(i).image,
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            );
          }).toList(),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10),

          child: AnimatedSmoothIndicator(
            activeIndex: active,
            count: image.length,
            effect: WormEffect(dotWidth: 10, dotHeight: 10),
          ),
        ),
      ],
    );
  }
}

List<String> image = [
  "assets/slider.jpeg",
  "assets/doctor.jpeg",
  "assets/nurce.jpeg",
  "assets/assesint.jpeg",
];
