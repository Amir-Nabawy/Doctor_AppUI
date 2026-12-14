import 'package:flutter/material.dart';
import 'package:flutter_application_1/ScreenApp/Onboarding.dart';

class DoctorApp extends StatelessWidget {
  const DoctorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Onboarding());
  }
}
