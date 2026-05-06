import 'package:flutter_test/flutter_test.dart';

import 'package:resep_nusantara/main.dart';

void main() {
  testWidgets('app starts on home page', (WidgetTester tester) async {
    await tester.pumpWidget(const ResepNusantaraApp());

    expect(find.text('Resep Nusantara'), findsOneWidget);
    expect(find.text('Ke Login'), findsOneWidget);
  });
}
