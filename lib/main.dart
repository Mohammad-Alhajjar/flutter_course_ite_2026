import 'package:flutter/material.dart';
import 'package:resposive_adaptive/views/adaptive_layout.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: AdaptiveLayout());
  }
}
