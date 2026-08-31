import 'package:fintech_encryption_poc/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('FintechApp smoke test - loads LoginScreen', (WidgetTester tester) async {
    await tester.pumpWidget(const FintechApp());
    await tester.pumpAndSettle();

    expect(find.text('FinSecure Bank'), findsOneWidget);
    expect(find.text('Secure Login'), findsOneWidget);
  });
}