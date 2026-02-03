import 'package:counter_provider_application/counter_provider.dart';
import 'package:counter_provider_application/listmap_provider.dart';
import 'package:counter_provider_application/listpage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ListmapProvider()),
        ChangeNotifierProvider(create: (context) => CounterProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Listpage());
    // home: ChangeNotifierProvider(
    //   create: (_) => CounterProvider(),
    //   child: MainApp(),
    // ),
  }
}

class MainApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    print("build function calledd!!!");
    return Scaffold(
      appBar: AppBar(
        title: const Text("counter"),
        backgroundColor: Colors.blueGrey,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w400,
          color: Colors.black,
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 40,
        children: [
          Center(
            child: Consumer(
              builder: (ctx, _, __) {
                print("Consumer context called !!!");
                return Text(
                  '${Provider.of<CounterProvider>(ctx, listen: true).getCount()}',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 20,
            children: [
              ElevatedButton(
                onPressed: () {
                  Provider.of<CounterProvider>(
                    context,
                    listen: false,
                  ).incrementCount();
                },
                child: Icon(Icons.add, size: 20, weight: 30),
              ),
              ElevatedButton(
                onPressed: () {
                  Provider.of<CounterProvider>(
                    context,
                    listen: false,
                  ).decrementCount();
                },
                child: Icon(Icons.remove, size: 20, weight: 30),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
