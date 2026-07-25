import 'package:flutter/material.dart';
import 'package:medical_app/app_screens/home/homescreen.dart';
import 'package:medical_app/app_screens/slidescreen.dart';
import 'package:medical_app/authservices/authservices.dart';

class Wrapper extends StatelessWidget {
  const Wrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthService authService = AuthService();

    return FutureBuilder(
      future: Future.wait([
        authService.isUserLoggedIn(),
        authService.getUserRole(),
      ]),
      builder: (context, AsyncSnapshot<List<dynamic>> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFF02776B)),
            ),
          );
        }

        bool isLoggedIn = snapshot.data?[0] ?? false;
        String? role = snapshot.data?[1];

        if (!isLoggedIn) {
          return const SlideScreen();
        }

        if (role == 'admin') {
          return const HomeScreen(); // AdminDashboard();
        }
        return const HomeScreen();
      },
    );
  }
}
