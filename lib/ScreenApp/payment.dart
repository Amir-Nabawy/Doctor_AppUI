import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_widget/AppButtom.dart';
import 'package:flutter_application_1/Custom_widget/date_Visa.dart';
import 'package:flutter_application_1/ScreenApp/Successfully.dart';

class Payment extends StatelessWidget {
  const Payment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff5A88C6),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25.0,
                    vertical: 80,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back_ios, fontWeight: .w600),
                        ),
                      ),
                      SizedBox(width: 80),
                      Text(
                        "Payment",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: .w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            Center(
              child: Text(
                "\$120.00",
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: .w700,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 60),
            Container(
              height: 580,
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 30),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                color: Colors.white,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Doctor Chanaling Payment Method",
                      style: TextStyle(fontSize: 20, fontWeight: .w700),
                    ),
                    SizedBox(height: 20),
                    Row(
                      children: [
                        Container(
                          height: 50,
                          width: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Color(0xff5A88C6),
                          ),
                          child: Center(
                            child: Text(
                              "Card Payment",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: .w600,
                                color: const Color.fromARGB(255, 255, 253, 253),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 22),
                        Container(
                          height: 50,
                          width: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Color.fromARGB(255, 216, 216, 216),
                          ),
                          child: Center(
                            child: Text(
                              "Cash Payment",
                              style: TextStyle(fontSize: 15, fontWeight: .w600),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25),
                    Text(
                      "Card Number",
                      style: TextStyle(fontSize: 18, fontWeight: .w600),
                    ),
                    SizedBox(height: 15),
                    DatePayVisa(text: "   1234 9874 8523 9851"),
                    SizedBox(height: 25),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Expiry Date",
                              style: TextStyle(fontSize: 18, fontWeight: .w600),
                            ),
                            SizedBox(height: 15),
                            SizedBox(
                              width: 190,
                              child: DatePayVisa(text: "   10/02/2022"),
                            ),
                          ],
                        ),
                        SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "CVV",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: .w600,
                                ),
                              ),
                              SizedBox(height: 15),
                              SizedBox(
                                width: 150,
                                child: DatePayVisa(text: "   204"),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 25),
                    Text(
                      "Name",
                      style: TextStyle(fontSize: 18, fontWeight: .w600),
                    ),
                    SizedBox(height: 15),
                    DatePayVisa(text: "   Pankaj Sharma"),
                    SizedBox(height: 25),
                    InkWell(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PaymentSuccessfully(),
                          ),
                          (e) => false,
                        );
                      },
                      child: AppButtom(text: "Pay Now"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
