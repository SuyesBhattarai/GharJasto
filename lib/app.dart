
import 'package:flutter/material.dart';
import 'package:ghar_jasto/pages/dashboard_page.dart';

import 'package:ghar_jasto/pages/login_page.dart';
import 'package:ghar_jasto/pages/onboarding_page_one.dart';
import 'package:ghar_jasto/pages/signup_page.dart';
import 'package:ghar_jasto/pages/splash_screenpage.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GharJasto',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: DashboardPage(),
    );
  }
}
