import 'package:flutter_test/flutter_test.dart';
import 'package:untitled3/main.dart';

void main() {
  testWidgets('SignVisionApp renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const SignVisionApp());
    expect(find.text('Sign Vision'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });
}
