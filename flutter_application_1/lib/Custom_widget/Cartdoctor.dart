import 'package:flutter/material.dart';
import 'package:flutter_application_1/ScreenApp/Appointment.dart';

class CartDoctor extends StatelessWidget {
  const CartDoctor({
    super.key,
    required this.color,
    required this.image,
    required this.icon, required this.nameDR, required this.text,
  });
  final String nameDR;
  final String text;
  final Color color;
  final String image;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      height: 160,
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: color,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset(image, width: 138),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 15),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  // mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        nameDR,
                        style: TextStyle(fontSize: 18, fontWeight: .w600),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    Icon(icon, color: Color(0xff0B8FAC)),
                  ],
                ),
                SizedBox(height: 15),
                Text(
                    text,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: .w500,
                    color: const Color.fromARGB(255, 120, 118, 118),
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Color(0xff5A88C6),
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Appointment(),
                            ),
                          );
                        },
                        child: Text(
                          "Book",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                    Spacer(),
                    Image.asset("assets/Vector.png"),
                    SizedBox(width: 5),
                    Text(
                      "5.0",
                      style: TextStyle(fontSize: 16, fontWeight: .w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
