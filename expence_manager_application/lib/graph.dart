import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

class Graph extends StatefulWidget {
  const Graph({super.key});

  @override
  State<StatefulWidget> createState() => GraphState();
}

class GraphState extends State {
  final dataMap = <String, double>{
    "Food": 650,
    "Fuel": 600,
    "Medicine": 500,
    "Entertainment": 475,
    "Shopping": 325,
  };

  final colorList = <Color>[
    const Color.fromRGBO(214, 3, 3, 0.7),
    const Color.fromRGBO(0, 148, 255, 0.7),
    const Color.fromRGBO(0, 174, 91, 0.7),
    const Color.fromRGBO(100, 62, 255, 0.7),
    const Color.fromRGBO(214, 38, 196, 0.7),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
      body: Column(
        children: [
          const SizedBox(
            height: 40,
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: PieChart(
              dataMap: dataMap,
              chartRadius: 175,
              ringStrokeWidth: 30,
              chartType: ChartType.ring,
              colorList: colorList,
            ),
          ),
        ],
      ),
    );
  }
}
