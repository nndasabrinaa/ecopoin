import 'package:flutter_test/flutter_test.dart';
import 'package:belajar_flutter/main.dart';

void main() {
  testWidgets('EcoPoin app renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const EcoPoinApp());
    expect(find.byType(EcoPoinApp), findsOneWidget);
  });
}