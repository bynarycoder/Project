import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naira_demo/main.dart';

void main() {
  testWidgets('dashboard shows demo balance and transfer actions', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: NairaDemoApp()));
    await tester.pumpAndSettle();
    expect(find.text('NAIRA DEMO • NOT A BANK'), findsOneWidget);
    expect(find.text('To OPay'), findsOneWidget);
    expect(find.text('To Bank'), findsOneWidget);
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
  });
}
