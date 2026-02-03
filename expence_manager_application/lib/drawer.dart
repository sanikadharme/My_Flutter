
import 'package:expence_manager_application/category.dart';
import 'package:expence_manager_application/graph.dart';
import 'package:expence_manager_application/homepage.dart';
import 'package:expence_manager_application/trash.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => MyHomePageState();
}

class MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;
  static List options = <Widget>[
    const Homepage(),
    const Graph(),
    const Category(),
    const Trash(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        title: Row(
          children: [
            Text(
              "November 2024",
              style: GoogleFonts.poppins(
                  fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(
              width: 10,
            ),
            const Icon(Icons.keyboard_arrow_down)
          ],
        ),
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      body: Center(
        child: options[_selectedIndex],
      ),
      drawer: Drawer(
        // Add a ListView to the drawer. This ensures the user can scroll
        // through the options in the drawer if there isn't enough vertical
        // space to fit everything.
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 60,
              ),
              Text(
                "Expence Manager",
                style: GoogleFonts.poppins(
                    fontSize: 20, fontWeight: FontWeight.w400),
              ),
              Text(
                "Saves all your Transaction",
                style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: const Color.fromRGBO(0, 0, 0, 0.4)),
              ),
              const SizedBox(
                height: 20,
              ),
              ListView(
                shrinkWrap: true,
                // Important: Remove any padding from the ListView.
                padding: EdgeInsets.zero,
                children: [
                  ListTile(
                    selectedColor: const Color.fromRGBO(14, 161, 125, 1),
                    title: Row(
                      children: [
                        Image.asset("assets/transaction.png"),
                        const SizedBox(
                          width: 15,
                        ),
                        Text(
                          "Transactions",
                          style: GoogleFonts.poppins(
                              fontSize: 20, fontWeight: FontWeight.w400),
                        )
                      ],
                    ),
                    selected: _selectedIndex == 0,
                    onTap: () {
                      // Update the state of the app
                      _onItemTapped(0);
                      // Then close the drawer
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    selectedColor: const Color.fromRGBO(14, 161, 125, 1),
                    title: Row(
                      children: [
                        Image.asset("assets/piechart.png"),
                        const SizedBox(
                          width: 15,
                        ),
                        Text(
                          "Graph",
                          style: GoogleFonts.poppins(
                              fontSize: 20, fontWeight: FontWeight.w400),
                        )
                      ],
                    ),
                    selected: _selectedIndex == 1,
                    onTap: () {
                      // Update the state of the app
                      _onItemTapped(1);
                      // Then close the drawer
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    selectedColor: const Color.fromRGBO(14, 161, 125, 1),
                    title: Row(
                      children: [
                        Image.asset("assets/category.png"),
                        const SizedBox(
                          width: 15,
                        ),
                        Text(
                          "Category",
                          style: GoogleFonts.poppins(
                              fontSize: 20, fontWeight: FontWeight.w400),
                        )
                      ],
                    ),
                    selected: _selectedIndex == 2,
                    onTap: () {
                      // Update the state of the app
                      _onItemTapped(2);
                      // Then close the drawer
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    selectedColor: const Color.fromRGBO(14, 161, 125, 1),
                    title: Row(
                      children: [
                        Image.asset("assets/trash.png"),
                        const SizedBox(
                          width: 15,
                        ),
                        Text(
                          "Trash",
                          style: GoogleFonts.poppins(
                              fontSize: 20, fontWeight: FontWeight.w400),
                        )
                      ],
                    ),
                    selected: _selectedIndex == 3,
                    onTap: () {
                      // Update the state of the app
                      _onItemTapped(3);
                      // Then close the drawer
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    selectedColor: const Color.fromRGBO(14, 161, 125, 1),
                    title: Row(
                      children: [
                        Image.asset("assets/person.png"),
                        const SizedBox(
                          width: 15,
                        ),
                        Text(
                          "About us",
                          style: GoogleFonts.poppins(
                              fontSize: 20, fontWeight: FontWeight.w400),
                        )
                      ],
                    ),
                    selected: _selectedIndex == 4,
                    onTap: () {
                      // Update the state of the app
                      _onItemTapped(3);
                      // Then close the drawer
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
