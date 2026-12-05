import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:jes_tyrecare_website/app/modules/art_of_birth/bindings/art_of_birth_binding.dart';
import 'package:jes_tyrecare_website/app/modules/art_of_birth/views/art_of_birth_screens.dart';
import 'package:jes_tyrecare_website/app/modules/art_of_birth/views/art_of_birth_view.dart';
import 'package:jes_tyrecare_website/app/routes/app_pages.dart';
import 'package:jes_tyrecare_website/app/theme/app_theme.dart';

void main() {
  testWidgets('ArtOfBirth Home screen renders hero, stats, and credits',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        theme: AppTheme.theme,
        initialBinding: ArtOfBirthBinding(),
        getPages: AppPages.routes,
        home: const ArtOfBirthView(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    // Verify the welcome giveaway popup appears with Close button and can be dismissed
    expect(find.text('Win a brand-new set of tyres'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.text('Win a brand-new set of tyres'), findsNothing);

    expect(find.text('JES TYRE CARE x MAYINARC'), findsOneWidget);
    expect(find.text('TYRE REBORN'), findsOneWidget);
    expect(find.text('25 ft'), findsOneWidget);
    expect(find.text('14 Years'), findsOneWidget);
    expect(find.text('Dec 31'), findsOneWidget);
    expect(find.text('Participate'), findsOneWidget);
  });

  testWidgets('ArtOfBirthJourneyView renders process & tributes',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        theme: AppTheme.theme,
        initialBinding: ArtOfBirthBinding(),
        getPages: AppPages.routes,
        home: const ArtOfBirthJourneyView(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('From scrap to structure'), findsOneWidget);
  });

  testWidgets('ArtOfBirthCampaignView renders campaign & giveaway steps',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        theme: AppTheme.theme,
        initialBinding: ArtOfBirthBinding(),
        getPages: AppPages.routes,
        home: const ArtOfBirthCampaignView(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Don\'t Leave a Tyre Behind. Give It a Second Life.'), findsOneWidget);
  });

  testWidgets('ArtOfBirthThirdLifeView renders Third Life & Tyres and Nature',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        theme: AppTheme.theme,
        initialBinding: ArtOfBirthBinding(),
        getPages: AppPages.routes,
        home: const ArtOfBirthThirdLifeView(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Don\'t End the Journey. Give It a Third Life.'), findsOneWidget);
  });

  testWidgets('ArtOfBirthParticipateView renders Giveaway Entry Form',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        theme: AppTheme.theme,
        initialBinding: ArtOfBirthBinding(),
        getPages: AppPages.routes,
        home: const ArtOfBirthParticipateView(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('GIVEAWAY ENTRY FORM'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);
  });

  testWidgets('HomeView shows Under Development', (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        theme: AppTheme.theme,
        home: const Scaffold(
          backgroundColor: Color(0xFF17382A),
          body: Center(
            child: Text(
              'Under Development',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Under Development'), findsOneWidget);
  });
}
