import 'package:flutter/material.dart';
import 'package:portfolio/core/themes/apptheme.dart';
import 'package:portfolio/features/homepage/screens/homepage.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shivam Chaudhari',
      theme: AppTheme.darkTheme,
      home: HomePage(),
    );
  }
}
