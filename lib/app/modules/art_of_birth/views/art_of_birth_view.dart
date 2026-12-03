import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_colors.dart';
import '../controllers/art_of_birth_controller.dart';
import '../widgets/event_sections.dart';
import '../widgets/scroll_reveal.dart';
import '../widgets/tyre_reborn_sections.dart';

class ArtOfBirthView extends GetView<ArtOfBirthController> {
  const ArtOfBirthView({super.key});

  @override
  Widget build(BuildContext context) {
    final sc = controller.scrollController;

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: Obx(
        () => controller.showBackToTop.value
            ? FloatingActionButton.small(
                onPressed: controller.scrollToTop,
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.accent,
                tooltip: 'Back to top',
                child: const Icon(Icons.keyboard_arrow_up),
              )
            : const SizedBox.shrink(),
      ),
      body: Column(
        children: [
          EventTopBar(
            onRsvpPressed: controller.scrollToRsvp,
            onJourneyPressed: controller.scrollToJourney,
            onCampaignPressed: controller.scrollToCampaign,
            onThirdLifePressed: controller.scrollToThirdLife,
            onGalleryPressed: controller.scrollToGallery,
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: sc,
              child: Column(
                children: [
                  EventHeroSection(
                    onReservePressed: controller.scrollToRsvp,
                    onExplorePressed: controller.scrollToThirdLife,
                    onJourneyPressed: controller.scrollToJourney,
                  ),
                  const EventStatsStrip(),
                  ScrollReveal(
                    scrollController: sc,
                    child: EventProcessSection(key: controller.journeyKey),
                  ),
                  ScrollReveal(
                    scrollController: sc,
                    child: EventGiveawaySection(key: controller.campaignKey),
                  ),
                  ScrollReveal(
                    scrollController: sc,
                    child: ThirdLifeSection(key: controller.thirdLifeKey),
                  ),
                  ScrollReveal(
                    scrollController: sc,
                    child: const TyresAndNatureSection(),
                  ),
                  ScrollReveal(
                    scrollController: sc,
                    child: const ArtistsAndMovementSection(),
                  ),
                  ScrollReveal(
                    scrollController: sc,
                    child: const TributesSection(),
                  ),
                  ScrollReveal(
                    scrollController: sc,
                    child: const EventCreditsSection(),
                  ),
                  ScrollReveal(
                    scrollController: sc,
                    child: EventGallerySection(key: controller.galleryKey),
                  ),
                  ScrollReveal(
                    scrollController: sc,
                    child: const RecognitionSection(),
                  ),
                  ScrollReveal(
                    scrollController: sc,
                    child: EventRsvpSection(key: controller.rsvpKey),
                  ),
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
