import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widgets_shalivskyi/main.dart';

void main() {
  testWidgets('Application widgets test', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Привітання'), findsOneWidget);
    expect(find.text('Підтвердити'), findsOneWidget);
    expect(find.text('Анімований лічильник'), findsOneWidget);
    expect(find.text('Бездротові навушники'), findsOneWidget);
  });
}