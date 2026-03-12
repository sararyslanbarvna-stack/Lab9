import 'package:flutter_test/flutter_test.dart';
import 'package:lab_9/main.dart';

void main() {
  testWidgets('App loads', (WidgetTester tester) async {

    await tester.pumpWidget(MyApp());

    expect(find.text('Register'), findsOneWidget);

  });
}