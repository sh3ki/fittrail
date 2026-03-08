import 'package:flutter_test/flutter_test.dart';
import 'package:fittrail/main.dart';

void main() {
  testWidgets('FitTrail smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FitTrailApp());
    expect(find.byType(FitTrailApp), findsOneWidget);
  });
}
