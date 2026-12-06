import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/services/google_form_service.dart';
import '../../../data/services/poster_download.dart';
import '../widgets/event_sections.dart';

class ArtOfBirthController extends GetxController {
  final scrollController = ScrollController();
  final journeyKey = GlobalKey();
  final campaignKey = GlobalKey();
  final thirdLifeKey = GlobalKey();
  final galleryKey = GlobalKey();
  final rsvpKey = GlobalKey();

  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final contactController = TextEditingController();
  final instagramController = TextEditingController();
  final vehicleController = TextEditingController();
  final locationController = TextEditingController();
  final tyreCountController = TextEditingController();

  final RxBool agreedToRules = false.obs;
  final RxBool showRulesError = false.obs;
  final RxBool isSubmitting = false.obs;
  final RxBool isSubmitted = false.obs;
  final RxBool submitFailed = false.obs;
  final RxBool showBackToTop = false.obs;

  Timer? _popupTimer;
  bool _popupLoopStarted = false;

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final shouldShow = scrollController.hasClients && scrollController.offset > 420;
    if (shouldShow != showBackToTop.value) {
      showBackToTop.value = shouldShow;
    }
  }

  /// Starts the 10-second timer for the giveaway popup if not yet submitted.
  void startWelcomePopupTimerIfNeeded() {
    if (_popupLoopStarted || isSubmitted.value) return;
    _popupLoopStarted = true;
    _schedulePopup(const Duration(seconds: 10));
  }

  void _schedulePopup(Duration delay) {
    _popupTimer?.cancel();
    if (isSubmitted.value) return;
    _popupTimer = Timer(delay, () async {
      if (isClosed || isSubmitted.value) return;
      if (Get.isDialogOpen == true) {
        _schedulePopup(const Duration(seconds: 10));
        return;
      }
      await Get.dialog(
        const GiveawayPopupDialog(),
        barrierDismissible: true,
        barrierColor: Colors.black.withValues(alpha: 0.72),
      );
      // If user closed the popup without submitting, show it again while exploring.
      if (!isClosed && !isSubmitted.value) {
        _schedulePopup(const Duration(seconds: 10));
      }
    });
  }

  void scrollToTop() {
    if (!scrollController.hasClients) return;
    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  void scrollToJourney() => _scrollToKey(journeyKey);
  void scrollToCampaign() => _scrollToKey(campaignKey);
  void scrollToThirdLife() => _scrollToKey(thirdLifeKey);
  void scrollToGallery() => _scrollToKey(galleryKey);
  void scrollToRsvp() => _scrollToKey(rsvpKey);

  void _scrollToKey(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return;
    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
    );
  }

  void toggleAgreed(bool? value) {
    agreedToRules.value = value ?? false;
    if (agreedToRules.value) {
      showRulesError.value = false;
    }
  }

  Future<void> downloadPoster() => triggerPosterDownload();

  Future<void> submitRsvp() async {
    if (isSubmitting.value) return;

    final formValid = formKey.currentState?.validate() ?? false;
    if (!agreedToRules.value) {
      showRulesError.value = true;
    }
    if (!formValid || !agreedToRules.value) return;

    submitFailed.value = false;
    isSubmitting.value = true;

    final name = nameController.text.trim();
    final mobile = contactController.text.trim();
    final instagram = instagramController.text.trim();
    final vehicle = vehicleController.text.trim();
    final location = locationController.text.trim();
    final tyres = tyreCountController.text.trim();

    final parts = <String>[
      'IG: $instagram',
      if (vehicle.isNotEmpty) 'Car: $vehicle',
      if (location.isNotEmpty) 'Location: $location',
      if (tyres.isNotEmpty) 'Tyres: $tyres',
      'Initiative: ART OF REBIRTH',
    ];

    final ok = await GoogleFormService.submitGiveawayEntry(
      name: name,
      mobileNumber: mobile,
      remarks: parts.join(' | '),
    );

    isSubmitting.value = false;
    if (ok) {
      isSubmitted.value = true;
      _popupTimer?.cancel();
      await triggerPosterDownload();
    } else {
      submitFailed.value = true;
    }
  }

  void resetRsvp() {
    nameController.clear();
    contactController.clear();
    instagramController.clear();
    vehicleController.clear();
    locationController.clear();
    tyreCountController.clear();
    agreedToRules.value = false;
    showRulesError.value = false;
    submitFailed.value = false;
    isSubmitted.value = false;
  }

  @override
  void onClose() {
    _popupTimer?.cancel();
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    nameController.dispose();
    contactController.dispose();
    instagramController.dispose();
    vehicleController.dispose();
    locationController.dispose();
    tyreCountController.dispose();
    super.onClose();
  }
}
