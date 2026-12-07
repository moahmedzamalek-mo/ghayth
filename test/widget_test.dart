import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ghayth_app2/main.dart';
import 'package:ghayth_app2/screens/auth/login_screen.dart';

void main() {
  testWidgets('GhaythApp builds smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const GhaythApp());
    expect(find.text('GHAYTH'), findsOneWidget);
  });

  testWidgets('LoginScreen displays Continue as Offline button', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Continue as Offline'), findsOneWidget);
    expect(find.text('Continue as guest'), findsNothing);
  });
}
