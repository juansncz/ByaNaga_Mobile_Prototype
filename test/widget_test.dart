import 'package:flutter_test/flutter_test.dart';
import 'package:project/main.dart'; // Ensure this matches your 'name' in pubspec.yaml

void main() {
  testWidgets('App load smoke test', (WidgetTester tester) async {
    // 1. Point to the correct class name: ByNagaApp
    // 2. Pass the required initialRoute parameter
    await tester.pumpWidget(const ByNagaApp(initialRoute: '/login'));

    // 3. Verify that the login page actually loads.
    // Instead of looking for a counter, we look for your brand or login text.
    expect(
      find.text('Join ByaNaga'),
      findsNothing,
    ); // This is on Register, so it should be nothing
    expect(
      find.text('ByaNaga'),
      findsWidgets,
    ); // This should appear in your AppBar or Header

    // 4. Verify that we have a login button
    expect(find.text('Login'), findsOneWidget);
  });
}
