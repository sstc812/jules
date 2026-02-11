// Copyright 2014 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter/material.dart';
import '../../lib/calculator/home.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final TestWidgetsFlutterBinding binding = TestWidgetsFlutterBinding.ensureInitialized();
  if (binding is LiveTestWidgetsFlutterBinding) {
    binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;
  }

  testWidgets('Flutter calculator app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: Calculator()));

    final Finder oneButton = find.widgetWithText(InkResponse, '1');
    expect(oneButton, findsOneWidget);

    final Finder twoButton = find.widgetWithText(InkResponse, '2');
    expect(twoButton, findsOneWidget);

    await tester.tap(oneButton);
    await tester.pump();
    await tester.tap(twoButton);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1)); // Wait until it has finished.

    final Finder display = find.widgetWithText(CalcDisplay, '12');
    expect(display, findsOneWidget);
  });

  testWidgets('Flutter calculator app C button test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: Calculator()));

    await tester.tap(find.widgetWithText(InkResponse, '1'));
    await tester.pump();
    await tester.tap(find.widgetWithText(InkResponse, '2'));
    await tester.pump();
    await tester.tap(find.widgetWithText(InkResponse, '3'));
    await tester.pump();

    expect(find.widgetWithText(CalcDisplay, '123'), findsOneWidget);

    final Finder cButton = find.widgetWithText(InkResponse, 'C');
    expect(cButton, findsOneWidget);

    await tester.tap(cButton);
    await tester.pump();
    expect(find.widgetWithText(CalcDisplay, '12'), findsOneWidget);

    await tester.tap(cButton);
    await tester.pump();
    expect(find.widgetWithText(CalcDisplay, '1'), findsOneWidget);
  });

  testWidgets('Flutter calculator app AC button test', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: Calculator()));

    await tester.tap(find.widgetWithText(InkResponse, '1'));
    await tester.pump();
    await tester.tap(find.widgetWithText(InkResponse, '2'));
    await tester.pump();
    await tester.tap(find.widgetWithText(InkResponse, '+'));
    await tester.pump();
    await tester.tap(find.widgetWithText(InkResponse, '3'));
    await tester.pump();

    expect(find.widgetWithText(CalcDisplay, '12 + 3'), findsOneWidget);

    final Finder acButton = find.widgetWithText(InkResponse, 'AC');
    expect(acButton, findsOneWidget);

    await tester.tap(acButton);
    await tester.pump();
    expect(find.widgetWithText(CalcDisplay, ''), findsOneWidget);
  });
}
