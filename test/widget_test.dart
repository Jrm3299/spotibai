import 'package:flutter_test/flutter_test.dart';
import 'package:spotibai/main.dart';

void main() {
  testWidgets('SPOTIBAI smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SpotibaiApp());
    expect(find.text('SPOTIBAI'), findsWidgets);
  });
}
