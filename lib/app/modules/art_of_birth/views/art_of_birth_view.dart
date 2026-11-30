import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_colors.dart';
import '../controllers/art_of_birth_controller.dart';
import '../widgets/event_sections.dart';

class ArtOfBirthView extends GetView<ArtOfBirthController> {
  const ArtOfBirthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          EventTopBar(onRsvpPressed: controller.scrollToRsvp),
          Expanded(
            child: SingleChildScrollView(
              controller: controller.scrollController,
              child: Column(
                children: [
                  EventHeroSection(onReservePressed: controller.scrollToRsvp),
                  const EventStatsStrip(),
                  const EventProcessSection(),
                  const EventGiveawaySection(),
                  const EventCreditsSection(),
                  const EventGallerySection(),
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
