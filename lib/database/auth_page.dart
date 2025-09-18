import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../pages/intro_page1.dart';
import '../pages/login_page.dart';
import '../pages/home_page2.dart';
import '../pages/home_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, AsyncSnapshot) {
          //user login
          if (AsyncSnapshot.hasData) {
            return const HomePage2();
          }
          //user not login
          else {
            return LoginPage();
          }
        },
      ),
    );
  }
}
