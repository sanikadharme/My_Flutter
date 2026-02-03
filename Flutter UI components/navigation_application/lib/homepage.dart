import 'package:flutter/material.dart';
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Screen")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Navigate to Details screen with data
                Navigator.pushNamed(
                  context,
                  '/details',
                  arguments: 'Hello from HomeScreen!',
                );
              },
              child: Text("Go to Details"),
            ),
            ElevatedButton(
              onPressed: () {
                // Navigate to Profile screen without data
                Navigator.pushNamed(context, '/profile');
              },
              child: Text("Go to Profile"),
            ),
          ],
        ),
      ),
    );
  }
}
