import 'package:flutter/material.dart';
import 'ecopoin/onboarding_screen.dart';

void main() {
  runApp(const EcoPoinApp());
}

class EcoPoinApp extends StatelessWidget {
  const EcoPoinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoPoin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const OnboardingScreen(),
    );
  }
}