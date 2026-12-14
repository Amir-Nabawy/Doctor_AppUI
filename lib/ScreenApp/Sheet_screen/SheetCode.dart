import 'package:flutter/material.dart';
import 'package:flutter_application_1/Custom_widget/AppButtom.dart';
import 'package:flutter_application_1/Custom_widget/onbox.dart';
import 'package:flutter_application_1/ScreenApp/Sheet_screen/NewPassword.dart';

class SheetCode extends StatefulWidget {
  const SheetCode({super.key});

  @override
  State<SheetCode> createState() => _SheetCodeState();
}

class _SheetCodeState extends State<SheetCode> {
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 420,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Divider(
              endIndent: 100,
              indent: 100,
              color: Colors.grey,
              thickness: 7,
              radius: BorderRadius.circular(10),
            ),
            SizedBox(height: 50),
            Text(
              "Enter 4 Digits Code",
              style: TextStyle(
                fontWeight: .w600,
                fontSize: 22,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 7),
            Text(
              "Enter the 4 digits code that you received on \nyour email.",
              style: TextStyle(fontSize: 14, color: Color(0xff5A88C6)),
            ),
            SizedBox(height: 27),
            Form(
              key: formkey,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [OnBox(), OnBox(), OnBox(), OnBox()],
              ),
            ),
            SizedBox(height: 35),
            InkWell(
              onTap: () {
                if (formkey.currentState!.validate()) {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => NewPassword(),
                  );
                }
              },
              child: AppButtom(text: "Continue"),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
