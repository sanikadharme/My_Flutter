import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  final bool hideMessage = false; // used for Offstage

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      body: ListView(
        children: [

          /// 🔷 STACK (Header with overlay)
          Stack(
            children: [
              Container(
                height: 160,
                color: Colors.blue,
              ),
              Positioned(
                bottom: 20,
                left: 20,
                child: Text(
                  "Dashboard",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 20),

          /// 🔷 ROW + EXPANDED (Stats)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(child: statBox("Projects", "5")),
                SizedBox(width: 10),
                Expanded(child: statBox("Skills", "Flutter")),
                SizedBox(width: 10),
                Expanded(child: statBox("Status", "Fresher")),
              ],
            ),
          ),

          SizedBox(height: 20),

          /// 🔷 WRAP (Tags)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                chip("Flutter"),
                chip("Dart"),
                chip("Firebase"),
                chip("API"),
                chip("UI"),
              ],
            ),
          ),

          SizedBox(height: 20),

          /// 🔷 GRIDVIEW (Gallery)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              // GridView inside ListView needs these!
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: [
                gridItem(Colors.red),
                gridItem(Colors.green),
                gridItem(Colors.blue),
                gridItem(Colors.orange),
              ],
            ),
          ),

          SizedBox(height: 20),

          /// 🔷 CENTER
          Center(
            child: Text(
              "Recent Activities",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          SizedBox(height: 10),

          /// 🔷 COLUMN inside LISTVIEW
          Column(
            children: [
              listItem("Learned Flutter Layouts"),
              listItem("Built Dashboard UI"),
              listItem("Prepared for Interview"),
            ],
          ),

          SizedBox(height: 20),

          /// 🔷 OFFSTAGE (Hidden widget)
          Offstage(
            offstage: hideMessage,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: EdgeInsets.all(16),
                color: Colors.green.shade100,
                child: Text("This message is hidden using Offstage"),
              ),
            ),
          ),

          SizedBox(height: 40),
        ],
      ),
    );
  }

  /// 🔹 STAT BOX
  Widget statBox(String title, String value) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(value,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Text(title),
        ],
      ),
    );
  }

  /// 🔹 CHIP
  Widget chip(String label) {
    return Chip(
      label: Text(label),
      backgroundColor: Colors.blue.shade50,
    );
  }

  /// 🔹 GRID ITEM
  Widget gridItem(Color color) {
    return Container(
      color: color,
      child: Center(
        child: Text(
          "Item",
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  /// 🔹 LIST ITEM
  Widget listItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 10),
            Expanded(child: Text(text)),
          ],
        ),
      ),
    );
  }
}
