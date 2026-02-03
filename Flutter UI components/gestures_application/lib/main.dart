import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GestureMoveExample(),
    );
  }
}

class GestureMoveExample extends StatefulWidget {
  const GestureMoveExample({super.key});

  @override
  State<GestureMoveExample> createState() => _GestureMoveExampleState();
}

class _GestureMoveExampleState extends State<GestureMoveExample> {
  String message = "Perform a gesture";

  double verticalOffset = 0;
  double horizontalOffset = 0;
  Offset panOffset = Offset.zero;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("GestureDetector – Drag Movement")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [

          // ✅ TAP / DOUBLE TAP / LONG PRESS (NO MOVE)
          GestureDetector(
            onTap: () => setState(() => message = "Tap"),
            onDoubleTap: () => setState(() => message = "Double Tap"),
            onLongPress: () => setState(() => message = "Long Press"),
            child: box("Tap Gestures", Colors.blue),
          ),

          // ✅ VERTICAL DRAG (UP / DOWN MOVE)
          GestureDetector(
            onVerticalDragUpdate: (details) {
              setState(() {
                verticalOffset += details.delta.dy;
                message = "Vertical Drag Moving";
              });
            },
            child: Transform.translate(
              offset: Offset(0, verticalOffset),
              child: box("Vertical Drag", Colors.green),
            ),
          ),

          // ✅ HORIZONTAL DRAG (LEFT / RIGHT MOVE)
          GestureDetector(
            onHorizontalDragUpdate: (details) {
              setState(() {
                horizontalOffset += details.delta.dx;
                message = "Horizontal Drag Moving";
              });
            },
            child: Transform.translate(
              offset: Offset(horizontalOffset, 0),
              child: box("Horizontal Drag", Colors.orange),
            ),
          ),

          // ✅ PAN (FREE MOVE X + Y)
          GestureDetector(
            onPanUpdate: (details) {
              setState(() {
                panOffset += details.delta;
                message = "Pan Drag Moving";
              });
            },
            child: Transform.translate(
              offset: panOffset,
              child: box("Pan (Free Drag)", Colors.purple),
            ),
          ),

          Text(
            message,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget box(String text, Color color) {
    return Container(
      height: 80,
      width: 280,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}









// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: GestureMoveFixed(),
//     );
//   }
// }

// class GestureMoveFixed extends StatefulWidget {
//   const GestureMoveFixed({super.key});

//   @override
//   State<GestureMoveFixed> createState() => _GestureMoveFixedState();
// }

// class _GestureMoveFixedState extends State<GestureMoveFixed> {
//   Offset panPosition = const Offset(50, 150);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Correct Drag Movement")),
//       body: Stack(
//         children: [
//           Positioned(
//             left: panPosition.dx,
//             top: panPosition.dy,
//             child: GestureDetector(
//               onPanUpdate: (details) {
//                 setState(() {
//                   panPosition += details.delta;
//                 });
//               },
//               child: Container(
//                 height: 80,
//                 width: 200,
//                 alignment: Alignment.center,
//                 decoration: BoxDecoration(
//                   color: Colors.purple,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Text(
//                   "Drag Me",
//                   style: TextStyle(color: Colors.white, fontSize: 16),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }







