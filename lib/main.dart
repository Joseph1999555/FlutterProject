import 'package:flutter/material.dart';
import 'package:project/models/cart.dart';
import 'package:project/pages/intro_page1.dart';
import 'package:provider/provider.dart';



import 'package:firebase_core/firebase_core.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(ChangeNotifierProvider(
    create: (context) => Cart(),
    child: const MyApp(),
  )); 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return  const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IntroPage1(),
    );
  }
}
