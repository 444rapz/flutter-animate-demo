import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('flutter_animate Demo')),
        body: const DemoPage(),
      ),
    );
  }
}

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text('API 1: Fade In', style: TextStyle(fontSize: 18))
            .animate()
            .fadeIn(duration: 800.ms),

          SizedBox(height: 30),

          Text('API 2: Slide X', style: TextStyle(fontSize: 18))
            .animate()
            .slideX(begin: -1, duration: 600.ms),

          SizedBox(height: 30),

          Text('API 3: Scale', style: TextStyle(fontSize: 18))
            .animate()
            .scale(duration: 600.ms),

          SizedBox(height: 30),

          Text('API 4: Shimmer', style: TextStyle(fontSize: 18))
            .animate(onPlay: (c) => c.repeat())
            .shimmer(duration: 1200.ms),

        ],
      ),
    );
  }
}