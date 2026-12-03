import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/services/google_form_service.dart';
import '../../../data/services/poster_download.dart';

class ArtOfBirthController extends GetxController {
  final scrollController = ScrollController();
  final journeyKey = GlobalKey();
  final thirdLifeKey = GlobalKey();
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

  void scrollToJourney() => _scrollToKey(journeyKey);
  void scrollToThirdLife() => _scrollToKey(thirdLifeKey);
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
      'Initiative: TYRE REBORN',
    ];

    final ok = await GoogleFormService.submitGiveawayEntry(
      name: name,
      mobileNumber: mobile,
      remarks: parts.join(' | '),
    );

    isSubmitting.value = false;
    if (ok) {
      isSubmitted.value = true;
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
