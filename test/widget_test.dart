import 'package:flutter_test/flutter_test.dart';

import 'package:mercedes_f1_team/main.dart';

void main() {
  testWidgets('App loads the Mercedes dashboard', (WidgetTester tester) async {
    await tester.pumpWidget(const MercedesF1TeamApp());
    await tester.pump();

    expect(find.text('MERCEDES-AMG PETRONAS'), findsOneWidget);
  });
}
