import 'package:flutter_test/flutter_test.dart';

import 'package:sihatuk/main.dart';

void main() {
  testWidgets('App starts with the SIHATUK theme', (WidgetTester tester) async {
    await tester.pumpWidget(const SihatukApp());
    expect(find.text('SIHATUK'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });
}
