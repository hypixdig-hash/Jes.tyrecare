import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../../../theme/app_colors.dart';
import '../controllers/art_of_birth_controller.dart';
import '../widgets/event_sections.dart';
import '../widgets/scroll_reveal.dart';
import '../widgets/tyre_reborn_sections.dart';

/// Shared page shell for all TYRE REBORN screens, providing the sticky
/// [EventTopBar], scrollable content area, and [EventFooter].
class EventPageShell extends StatelessWidget {
  final String activeRoute;
  final List<Widget> children;

  const EventPageShell({
    super.key,
    required this.activeRoute,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final scrollController = ScrollController();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          EventTopBar(
            activeRoute: activeRoute,
            onRsvpPressed: () {
              if (activeRoute != Routes.ART_OF_BIRTH_PARTICIPATE) {
                Get.offNamed(Routes.ART_OF_BIRTH_PARTICIPATE);
              }
            },
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                children: [
                  ...children,
                  const EventFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Screen 2: Journey (Process + Artists + Tributes + Recognition)
class ArtOfBirthJourneyView extends GetView<ArtOfBirthController> {
  const ArtOfBirthJourneyView({super.key});

  @override
  Widget build(BuildContext context) {
    final sc = ScrollController();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          EventTopBar(
            activeRoute: Routes.ART_OF_BIRTH_JOURNEY,
            onRsvpPressed: () => Get.offNamed(Routes.ART_OF_BIRTH_PARTICIPATE),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: sc,
              child: Column(
                children: [
                  const EventProcessSection(),
                  ScrollReveal(scrollController: sc, child: const ArtistsAndMovementSection()),
                  ScrollReveal(scrollController: sc, child: const TributesSection()),
                  ScrollReveal(scrollController: sc, child: const RecognitionSection()),
                  const EventFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Screen 3: Gallery (9 Making-Of Photos with Full-Size Lightbox)
class ArtOfBirthGalleryView extends GetView<ArtOfBirthController> {
  const ArtOfBirthGalleryView({super.key});

  @override
  Widget build(BuildContext context) {
    return EventPageShell(
      activeRoute: Routes.ART_OF_BIRTH_GALLERY,
      children: const [
        EventGallerySection(),
      ],
    );
  }
}

/// Screen 4: Campaign (Tyre Recycling & Christmas Giveaway)
class ArtOfBirthCampaignView extends GetView<ArtOfBirthController> {
  const ArtOfBirthCampaignView({super.key});

  @override
  Widget build(BuildContext context) {
    return EventPageShell(
      activeRoute: Routes.ART_OF_BIRTH_CAMPAIGN,
      children: const [
        EventGiveawaySection(),
      ],
    );
  }
}

/// Screen 5: Third Life (Giving Materials a Third Life + Tyres & Nature)
class ArtOfBirthThirdLifeView extends GetView<ArtOfBirthController> {
  const ArtOfBirthThirdLifeView({super.key});

  @override
  Widget build(BuildContext context) {
    final sc = ScrollController();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          EventTopBar(
            activeRoute: Routes.ART_OF_BIRTH_THIRD_LIFE,
            onRsvpPressed: () => Get.offNamed(Routes.ART_OF_BIRTH_PARTICIPATE),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: sc,
              child: Column(
                children: [
                  const ThirdLifeSection(),
                  ScrollReveal(scrollController: sc, child: const TyresAndNatureSection()),
                  const EventFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Screen 6: Participate (Giveaway Entry Form + Poster Auto-Download)
class ArtOfBirthParticipateView extends GetView<ArtOfBirthController> {
  const ArtOfBirthParticipateView({super.key});

  @override
  Widget build(BuildContext context) {
    return EventPageShell(
      activeRoute: Routes.ART_OF_BIRTH_PARTICIPATE,
      children: const [
        EventRsvpSection(),
      ],
    );
  }
}
