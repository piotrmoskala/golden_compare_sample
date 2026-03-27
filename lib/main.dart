import 'package:flutter/material.dart';

import 'sample_golden_card.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF635BFF)),
        useMaterial3: true,
      ),
      home: const Scaffold(
        backgroundColor: Color(0xFFF3F5F9),
        body: Center(child: SampleGoldenCard()),
      ),
    );
  }
}
