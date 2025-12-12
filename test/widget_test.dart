import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab15/main.dart';

void main() {
  test('FunctionCalculator повинен правильно обчислювати значення функції', () {
    final calculator = FunctionCalculator();

    expect(calculator.calculate(0), 0);  // 8*0 - 9*0 = 0
    expect(calculator.calculate(1), -1); // 8*1 - 9*1 = -1
    expect(calculator.calculate(2), 14); // 8*4 - 9*2 = 32 - 18 = 14
    expect(calculator.calculate(-1), 17); // 8*1 - 9*(-1) = 8 + 9 = 17
  });
  testWidgets('Повинен містити заголовок з вказаним шаблоном', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text("AV-31: Student's last Flutter App"), findsOneWidget);
  });

  testWidgets('Повинен містити FloatingActionButton з іконкою camera_alt_outlined',
          (WidgetTester tester) async {
        await tester.pumpWidget(const MyApp());
        final fab = find.byType(FloatingActionButton);
        expect(fab, findsOneWidget);

        final fabWidget = tester.widget<FloatingActionButton>(fab);
        expect((fabWidget.child as Icon).icon, Icons.camera_alt_outlined);
      });

  testWidgets('Лічильник повинен збільшуватися на вказаний крок',
          (WidgetTester tester) async {
        await tester.pumpWidget(const MyApp());
        expect(find.text('0'), findsOneWidget);
        await tester.tap(find.byType(FloatingActionButton));
        await tester.pump();
        expect(find.text('6'), findsOneWidget);
        await tester.tap(find.byType(FloatingActionButton));
        await tester.pump();
        expect(find.text('12'), findsOneWidget);
      });
}