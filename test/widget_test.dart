import 'package:flutter_test/flutter_test.dart';

import 'package:number_generator/app.dart';

void main() {
  testWidgets('dashboard renders and reset works', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('HIGHER OR LOWER'), findsOneWidget);
    expect(find.text('LOWER'), findsOneWidget);
    expect(find.text('HIGHER'), findsOneWidget);
    expect(find.text('0/10'), findsOneWidget);

    await tester.ensureVisible(find.text('RESET GAME'));
    await tester.tap(find.text('RESET GAME'));
    await tester.pump();

    expect(find.text('New game started! Make your prediction.'), findsOneWidget);
  });
}
