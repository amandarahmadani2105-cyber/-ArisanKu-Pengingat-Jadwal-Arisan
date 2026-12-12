import 'package:flutter_test/flutter_test.dart';
import 'package:apk_arisanku/main.dart';

void main() {
  testWidgets('ArisanKu smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('ArisanKu - Pengingat Jadwal Arisan'), findsOneWidget);
  });
}