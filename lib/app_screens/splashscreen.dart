import 'dart:async';
import 'package:flutter/material.dart';
import 'package:medical_app/wrapper.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Navigate to the main screen after 3 seconds
    Timer(const Duration(seconds: 3), () {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (context) => Wrapper()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF005951),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Center(
            child: Card(
              child: Image(
                fit: BoxFit.cover,
                alignment: Alignment.center,
                image: AssetImage('assets/uploads/Splashlogo.png'),
                width: 200,
                height: 200,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
