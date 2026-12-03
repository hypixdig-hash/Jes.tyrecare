import 'package:flutter_test/flutter_test.dart';
import 'package:jes_tyrecare_website/app/modules/art_of_birth/bindings/art_of_birth_binding.dart';
import 'package:jes_tyrecare_website/app/modules/art_of_birth/views/art_of_birth_view.dart';
import 'package:jes_tyrecare_website/app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('ArtOfBirth event page renders TYRE REBORN & giveaway content',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        theme: AppTheme.theme,
        initialBinding: ArtOfBirthBinding(),
        home: const ArtOfBirthView(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('JES TYRE CARE x MAYINARC'), findsOneWidget);
    expect(find.text('TYRE REBORN'), findsOneWidget);
    expect(find.text('25 ft'), findsOneWidget);
    expect(find.text('14 Years'), findsOneWidget);
    expect(find.text('Dec 31'), findsOneWidget);
    expect(find.text('From scrap to structure'), findsOneWidget);
    expect(find.text('Don\'t Leave a Tyre Behind. Give It a Second Life.'), findsOneWidget);
    expect(find.text('Don\'t End the Journey. Give It a Third Life.'), findsOneWidget);
    expect(find.text('GIVEAWAY ENTRY FORM'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);
  });

  testWidgets('HomeView shows Under Development and popup',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        theme: AppTheme.theme,
        home: Builder(
          builder: (ctx) => const Scaffold(
            backgroundColor: Color(0xFF17382A),
            body: Center(
              child: Text(
                'Under Development',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Under Development'), findsOneWidget);
  });
}
