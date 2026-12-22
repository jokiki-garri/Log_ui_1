import 'package:flutter_test/flutter_test.dart';
import 'package:good_frequency_ui/main.dart';

void main() {
  testWidgets('Sign page opens with the main form', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Create an \n account'), findsOneWidget);
    expect(find.text('First Name'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);
  });
}