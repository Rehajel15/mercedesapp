import 'package:flutter_test/flutter_test.dart';

import 'package:mercedesapp/main.dart';

void main() {
  testWidgets('App lädt das Mercedes Dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const MercedesApp());
    await tester.pump();

    expect(find.text('Reignited.'), findsOneWidget);
  });
}
