import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nijaao_com/main.dart';

void main() {
  testWidgets('Nijaao Website renders header and brand title', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: NijaaoApp()));
    await tester.pumpAndSettle();

    expect(find.text('Nijaao'), findsWidgets);
  });
}
