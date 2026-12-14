import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_widget/AppButtom.dart';
import 'package:flutter_application_1/ScreenApp/BottomNavBar.dart';

class PaymentSuccessfully extends StatelessWidget {
  const PaymentSuccessfully({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 200),
              Center(child: Image.asset("assets/check.png", scale: 5)),
              SizedBox(height: 40),
              Text(
                "Congratulations",
                style: TextStyle(
                  fontSize: 45,
                  fontWeight: .w800,
                  color: Color(0xff5A88C6),
                ),
              ),
              SizedBox(height: 18),
              Text(
                "Your Payment Is Successfully",
                style: TextStyle(fontSize: 20, fontWeight: .w600),
              ),
              SizedBox(height: 180),
              InkWell(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => Bottomnavbar()),
                    (e) => false,
                  );
                },
                child: AppButtom(text: "Back"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
