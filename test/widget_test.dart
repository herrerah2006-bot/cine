import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_firebase_media/main.dart';

void main() {
  testWidgets('DocMediaApp builds without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const DocMediaApp());
    expect(find.byType(DocMediaApp), findsOneWidget);
  });
}
