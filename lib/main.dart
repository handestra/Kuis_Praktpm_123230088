import 'package:flutter/material.dart';
import 'package:kuis_praktpm_123230088/pages/login_page.dart';

void main() {
  runApp(const FoodApp());
}

class FoodApp extends StatelessWidget {
  const FoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food App',
      home: LoginPage(),
    );
  }
}
