// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: AnimationExample());
//   }
// }

// class AnimationExample extends StatefulWidget {
//   @override
//   State<AnimationExample> createState() => _AnimationExampleState();
// }

// class _AnimationExampleState extends State<AnimationExample>
//     with SingleTickerProviderStateMixin {
//   // Implicit animation state
//   bool _isBig = false;

//   // Explicit animation objects
//   late AnimationController _controller;
//   late Animation<double> _animation;

//   @override
//   void initState() {
//     super.initState();

//     // Initialize explicit animation controller
//     _controller = AnimationController(
//       vsync: this,
//       duration: Duration(seconds: 2),
//     );

//     // Tween for explicit animation (size from 50 to 200)
//     _animation = Tween<double>(
//       begin: 50,
//       end: 200,
//     ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

//     // Start explicit animation
//     _controller.repeat(reverse: true); // loops back and forth
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Implicit & Explicit Animation')),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // ================= Implicit Animation =================
//             // GestureDetector(
//             //   onTap: () {
//             //     setState(() {
//             //       _isBig = !_isBig; // toggle size and color
//             //     });
//             //   },
//             //   child: AnimatedContainer(
//             //     duration: Duration(seconds: 1),
//             //     width: _isBig ? 200 : 100,
//             //     height: _isBig ? 200 : 100,
//             //     color: _isBig ? Colors.blue : Colors.red,
//             //     alignment: Alignment.center,
//             //     child: Text(
//             //       'Tap me',
//             //       style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//             //     ),
//             //   ),
//             // ),
//             SizedBox(height: 50),

//             // ================= Explicit Animation =================
//             AnimatedBuilder(
//               animation: _animation,
//               builder: (context, child) {
//                 return Container(
//                   width: _animation.value,
//                   height: _animation.value,
//                   color: Colors.green,
//                   alignment: Alignment.center,
//                   child: Text(
//                     'Explicit',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// / FadeTransition , SlideTransition,ScaleTransition ,RotationTransition
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: FourAnimationsDemo(),
    );
  }
}

class FourAnimationsDemo extends StatefulWidget {
  const FourAnimationsDemo({super.key});

  @override
  State<FourAnimationsDemo> createState() => _FourAnimationsDemoState();
}

class _FourAnimationsDemoState extends State<FourAnimationsDemo>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  late Animation<double> fadeAnim;
  late Animation<double> scaleAnim;
  late Animation<Offset> slideAnim;
  late Animation<double> rotateAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    fadeAnim = Tween<double>(begin: 0, end: 1).animate(_controller);
    scaleAnim = Tween<double>(begin: 0.5, end: 1).animate(_controller);
    slideAnim = Tween<Offset>(
      begin: const Offset(0,-1), 
      end: Offset.zero,
    ).animate(_controller);
    rotateAnim = Tween<double>(begin: 0, end: 1).animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget animatedBox(Color color, String text) {
    return Container(
      width: 100,
      height: 100,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('4 Explicit Animations')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            /// 1️⃣ Fade
            FadeTransition(
              opacity: fadeAnim,
              child: animatedBox(Colors.blue, 'Fade'),
            ),

            /// 2️⃣ Scale
            ScaleTransition(
              scale: scaleAnim,
              child: animatedBox(Colors.green, 'Scale'),
            ),

            /// 3️⃣ Slide
            SlideTransition(
              position: slideAnim,
              child: animatedBox(Colors.orange, 'Slide'),
            ),

            /// 4️⃣ Rotation
            RotationTransition(
              turns: rotateAnim,
              child: animatedBox(Colors.red, 'Rotate'),
            ),
          ],
        ),
      ),
    );
  }
}
