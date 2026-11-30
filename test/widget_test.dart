import 'package:flutter_test/flutter_test.dart';
import 'package:jes_tyrecare_website/main.dart';

void main() {
  testWidgets('ArtOfBirth event page renders Tone 1 & giveaway content',
      (WidgetTester tester) async {
    await tester.pumpWidget(const JesTyrecareApp());
    await tester.pumpAndSettle();

    expect(find.text('JES TYRE CARE x MAYINARC'), findsOneWidget);
    expect(find.text('25 ft'), findsOneWidget);
    expect(find.text('10 Years'), findsOneWidget);
    expect(find.text('Dec 31'), findsOneWidget);
    expect(find.text('From scrap to structure'), findsOneWidget);
    expect(find.text('Win a brand-new set of tyres for your car'), findsOneWidget);
    expect(find.text('GIVEAWAY ENTRY FORM'), findsOneWidget);
    expect(find.text('Submit Entry'), findsOneWidget);
  });
}
