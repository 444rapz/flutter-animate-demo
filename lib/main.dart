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
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text('API 1: Fade In', style: TextStyle(fontSize: 18))
            .animate()
            .fadeIn(duration: 800.ms),

          SizedBox(height: 20),

          Text('API 2: Slide X', style: TextStyle(fontSize: 18))
            .animate()
            .slideX(begin: -1, duration: 600.ms),

          SizedBox(height: 20),

          Text('API 3: Scale', style: TextStyle(fontSize: 18))
            .animate()
            .scale(duration: 600.ms),

          SizedBox(height: 20),

          Text('API 4: Shimmer', style: TextStyle(fontSize: 18))
            .animate(onPlay: (c) => c.repeat())
            .shimmer(duration: 1200.ms),

          SizedBox(height: 20),

          Text('API 5: Slide Y', style: TextStyle(fontSize: 18))
            .animate()
            .slideY(begin: 1, duration: 600.ms),

          SizedBox(height: 20),

          Text('API 6: Blur', style: TextStyle(fontSize: 18))
            .animate()
            .blur(begin: Offset(10, 10), end: Offset(0, 0), duration: 800.ms),

          SizedBox(height: 20),

          Text('API 7: Rotate', style: TextStyle(fontSize: 18))
            .animate()
            .rotate(begin: -0.1, end: 0, duration: 600.ms),

          SizedBox(height: 20),

          Text('API 8: Flip', style: TextStyle(fontSize: 18))
            .animate()
            .flipH(duration: 800.ms),

          SizedBox(height: 20),

          Text('API 9: Tint', style: TextStyle(fontSize: 18))
            .animate()
            .tint(color: Colors.purple, duration: 1000.ms),

          SizedBox(height: 20),

          // API 10 - fadeIn + slideX (chain 2 API sekaligus)
          Text('API 10: Chain fadeIn + slideX', style: TextStyle(fontSize: 18))
            .animate()
            .fadeIn(duration: 600.ms)
            .slideX(begin: 1, duration: 600.ms),

        ],
      ),
    );
  }
}