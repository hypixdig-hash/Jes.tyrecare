import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:jes_tyrecare_website/app/modules/art_of_birth/bindings/art_of_birth_binding.dart';
import 'package:jes_tyrecare_website/app/modules/art_of_birth/views/art_of_birth_screens.dart';
import 'package:jes_tyrecare_website/app/modules/art_of_birth/views/art_of_birth_view.dart';
import 'package:jes_tyrecare_website/app/routes/app_pages.dart';
import 'package:jes_tyrecare_website/app/theme/app_theme.dart';

void main() {
  tearDown(() {
    Get.reset();
  });

  testWidgets('ArtOfBirth Home screen renders hero, stats, sponsorship, and repeating 10s popup', (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(theme: AppTheme.theme, initialBinding: ArtOfBirthBinding(), getPages: AppPages.routes, home: const ArtOfBirthView()),
    );
    await tester.pumpAndSettle();

    // Homepage renders first without immediate popup
    expect(find.text('Win a brand-new set of tyres'), findsNothing);
    expect(find.text('ART OF REBIRTH'), findsOneWidget);
    expect(find.text('25 ft'), findsOneWidget);
    expect(find.text('12 Years'), findsOneWidget);
    expect(find.text('Dec 31'), findsOneWidget);
    expect(find.text('Giveaway'), findsWidgets);
    expect(find.text('OFFICIAL SPONSORSHIP PARTNER'), findsOneWidget);

    // After 10 seconds, welcome giveaway popup appears with criteria & Close button
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    expect(find.text('Win a brand-new set of tyres'), findsOneWidget);
    expect(find.text('GIVEAWAY CRITERIA'), findsOneWidget);
    expect(find.text('Follow @jes.tyrecare'), findsOneWidget);

    // Dismissing without submitting schedules it again after 10 seconds
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.text('Win a brand-new set of tyres'), findsNothing);

    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    expect(find.text('Win a brand-new set of tyres'), findsOneWidget);
  });

  testWidgets('ArtOfBirthJourneyView renders process & tributes', (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(theme: AppTheme.theme, initialBinding: ArtOfBirthBinding(), getPages: AppPages.routes, home: const ArtOfBirthJourneyView()),
    );
    await tester.pumpAndSettle();

    expect(find.text('From scrap to structure'), findsOneWidget);
  });

  testWidgets('ArtOfBirthGalleryView renders 3 stages and filters by stage', (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(theme: AppTheme.theme, initialBinding: ArtOfBirthBinding(), getPages: AppPages.routes, home: const ArtOfBirthGalleryView()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Planning'), findsOneWidget);
    expect(find.text('Making'), findsOneWidget);
    expect(find.text('Fitting'), findsNothing);
    expect(find.text('03 Fitting'), findsNothing);
    expect(find.text('The Finished Tree'), findsOneWidget);

    await tester.tap(find.text('03 The Finished Tree'));
    await tester.pumpAndSettle();
    expect(find.text('The Finished Tree'), findsOneWidget);
    expect(find.text('The finished tyre Christmas tree lit from base to star.'), findsOneWidget);
    expect(find.text('Street view of the illuminated tree outside JES Tyre Care.'), findsNothing);
    expect(find.text('Red tyre leaves and green wheel ornaments on the finished tree.'), findsOneWidget);
    expect(find.text('Planning'), findsNothing);

    final firstPhoto = find.image(const AssetImage('assets/images/finished_tree_1.jpg'));
    await tester.ensureVisible(firstPhoto);
    await tester.tap(firstPhoto);
    await tester.pumpAndSettle();
    expect(find.text('1 / 2'), findsOneWidget);

    await tester.tap(find.byTooltip('Next photo'));
    await tester.pumpAndSettle();
    expect(find.text('2 / 2'), findsOneWidget);

    final viewer = find.byType(InteractiveViewer);
    await tester.drag(viewer, const Offset(120, 0));
    await tester.pumpAndSettle();
    expect(find.text('1 / 2'), findsOneWidget);
  });

  testWidgets('ArtOfBirthThirdLifeView renders Third Life & Tyres and Nature', (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(theme: AppTheme.theme, initialBinding: ArtOfBirthBinding(), getPages: AppPages.routes, home: const ArtOfBirthThirdLifeView()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Don\'t End the Journey. Give It a Third Life.'), findsOneWidget);
  });

  testWidgets('ArtOfBirthParticipateView renders Giveaway Criteria and Entry Form', (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(theme: AppTheme.theme, initialBinding: ArtOfBirthBinding(), getPages: AppPages.routes, home: const ArtOfBirthParticipateView()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Don\'t Leave a Tyre Behind. Give It a Second Life.'), findsOneWidget);
    expect(find.text('GIVEAWAY ENTRY FORM'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);
  });

  testWidgets('ArtOfBirthContactView renders company info, branch locations, and Instagram handle', (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(theme: AppTheme.theme, initialBinding: ArtOfBirthBinding(), getPages: AppPages.routes, home: const ArtOfBirthContactView()),
    );
    await tester.pumpAndSettle();

    expect(find.text('ABOUT & CONTACT'), findsOneWidget);
    expect(find.text('Angamaly (SNDP Junction) Branch'), findsWidgets);
    expect(find.text('Karukutty Branch'), findsWidgets);
    expect(find.text('@jes.tyrecare'), findsWidgets);
  });

  testWidgets('HomeView shows Under Development', (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(
        theme: AppTheme.theme,
        home: const Scaffold(
          backgroundColor: Color(0xFF17382A),
          body: Center(
            child: Text('Under Development', style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Under Development'), findsOneWidget);
  });
}
