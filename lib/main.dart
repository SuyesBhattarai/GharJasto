
import 'package:flutter/material.dart';
import 'pages/splash_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const GharJastoApp());
}

class GharJastoApp extends StatelessWidget {
  const GharJastoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GharJasto',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashScreen(),
    );
  }
}