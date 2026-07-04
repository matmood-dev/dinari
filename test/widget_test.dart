import 'package:flutter_test/flutter_test.dart';

import 'package:dinari/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DinariApp());
    expect(find.text('Dinari'), findsOneWidget);
  });
}
