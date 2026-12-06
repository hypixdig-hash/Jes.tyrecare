import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../../../theme/app_colors.dart';
import '../controllers/art_of_birth_controller.dart';
import '../widgets/event_sections.dart';

/// Screen 1 (Home): Hero 3D Tree + Stats Strip + Sponsorship Partner + Credits + Footer
class ArtOfBirthView extends GetView<ArtOfBirthController> {
  const ArtOfBirthView({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.startWelcomePopupTimerIfNeeded();
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          EventTopBar(
            activeRoute: Routes.ART_OF_BIRTH,
            onRsvpPressed: () => Get.offNamed(Routes.ART_OF_BIRTH_PARTICIPATE),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: controller.scrollController,
              child: Column(
                children: [
                  EventHeroSection(
                    onReservePressed: () => Get.offNamed(Routes.ART_OF_BIRTH_PARTICIPATE),
                    onExplorePressed: () => Get.offNamed(Routes.ART_OF_BIRTH_THIRD_LIFE),
                    onJourneyPressed: () => Get.offNamed(Routes.ART_OF_BIRTH_JOURNEY),
                  ),
                  const EventStatsStrip(),
                  const SponsorshipPartnerSection(),
                  const EventCreditsSection(),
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
