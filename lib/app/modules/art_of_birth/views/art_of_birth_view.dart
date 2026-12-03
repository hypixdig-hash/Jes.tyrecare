import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_colors.dart';
import '../controllers/art_of_birth_controller.dart';
import '../widgets/event_sections.dart';
import '../widgets/tyre_reborn_sections.dart';

class ArtOfBirthView extends GetView<ArtOfBirthController> {
  const ArtOfBirthView({super.key});

  @override
  Widget build(BuildContext context) {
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
              controller: controller.scrollController,
              child: Column(
                children: [
                  EventHeroSection(
                    onReservePressed: controller.scrollToRsvp,
                    onExplorePressed: controller.scrollToThirdLife,
                    onJourneyPressed: controller.scrollToJourney,
                  ),
                  const EventStatsStrip(),
                  EventProcessSection(key: controller.journeyKey),
                  EventGiveawaySection(key: controller.campaignKey),
                  ThirdLifeSection(key: controller.thirdLifeKey),
                  const TyresAndNatureSection(),
                  const ArtistsAndMovementSection(),
                  const TributesSection(),
                  const EventCreditsSection(),
                  EventGallerySection(key: controller.galleryKey),
                  const RecognitionSection(),
                  EventRsvpSection(key: controller.rsvpKey),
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
