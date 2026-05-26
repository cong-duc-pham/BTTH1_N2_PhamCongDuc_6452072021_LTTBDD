import 'package:flutter_test/flutter_test.dart';

import 'package:ui_login/main.dart';

void main() {
  testWidgets('shows app splash brand', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Jobspot'), findsOneWidget);
  });
}
