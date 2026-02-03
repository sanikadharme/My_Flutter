import 'package:flutter/material.dart';
import 'dictionary_ui.dart'; // or your actual screen file

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dictionary App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: DictionaryScreen(), // This should be your home screen
    );
  }
}
