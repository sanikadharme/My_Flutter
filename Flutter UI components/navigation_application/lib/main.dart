import 'package:flutter/material.dart';
import 'package:navigation_application/detailspage.dart';
import 'package:navigation_application/homepage.dart';
import 'package:navigation_application/profilepage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Named Routes Demo',
      // Initial screen
      initialRoute: '/',
      // Named routes declaration
      routes: {
        '/': (context) => HomeScreen(),
        '/details': (context) => DetailsScreen(),
        '/profile': (context) => ProfileScreen(),
      },
    );
  }
}
