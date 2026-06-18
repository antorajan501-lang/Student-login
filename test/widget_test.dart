import 'package:flutter_test/flutter_test.dart';

import 'package:student_login/main.dart';

void main() {
  testWidgets('Dashboard basic presence test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the dashboard screen loads and displays the title.
    expect(find.text('Student Login'), findsOneWidget);
    expect(find.text('Good Afternoon,'), findsOneWidget);
    expect(find.text('James Bond'), findsOneWidget);
  });
}
