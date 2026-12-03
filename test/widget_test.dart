import 'package:flutter_test/flutter_test.dart';
import 'package:interes_simple/main.dart';

void main() {
  testWidgets('Inicio muestra la fórmula', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('I = (P × R × T) / 100'), findsOneWidget);
    expect(find.text('Empezar'), findsOneWidget);
  });
}
