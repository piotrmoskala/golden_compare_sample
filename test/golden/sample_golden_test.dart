import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_compare_sample/sample_golden_card.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:snaptest/snaptest.dart';

void main() {
  testGoldens('sample golden stays consistent across machines', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(900, 700);
    addTearDown(tester.view.reset);

    await tester.pumpWidgetBuilder(
      const MaterialApp(
        home: Scaffold(
          backgroundColor: Color(0xFFF3F5F9),
          body: Center(child: SampleGoldenCard()),
        ),
      ),
      surfaceSize: const Size(900, 700),
    );

    await snap(matchToGolden: true, name: 'sample_golden_card');
  });
}
