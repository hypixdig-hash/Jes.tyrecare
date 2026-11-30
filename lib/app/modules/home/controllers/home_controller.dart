import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class HomeController extends GetxController {
  /// Show the event popup shortly after the page builds.
  @override
  void onReady() {
    super.onReady();
    Future.delayed(const Duration(milliseconds: 600), _showEventPopup);
  }

  void _showEventPopup() {
    Get.dialog(
      _ArtOfRebirthPopup(),
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.65),
    );
  }

  void goToEventPage() {
    Get.back(); // close popup
    Get.toNamed(Routes.ART_OF_BIRTH);
  }
}

/// The event popup widget — lives here so it has access to the controller
/// but stays outside HomeView to keep things tidy.
class _ArtOfRebirthPopup extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<HomeController>();
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 480;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isMobile ? 16 : 40,
        vertical: 32,
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 480),
        decoration: BoxDecoration(
          color: const Color(0xFF17382A), // Forest green
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFFB08D3C).withValues(alpha: 0.5)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Gold top accent bar
            Container(
              height: 4,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFB08D3C), Color(0xFFD4AF37), Color(0xFFB08D3C)],
                ),
                borderRadius: BorderRadius.vertical(top: Radius.circular(6)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 24, 28, 28),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'ART OF REBIRTH',
                        style: TextStyle(
                          color: Color(0xFFB08D3C),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: const Icon(
                          Icons.close,
                          color: Color(0xFFB08D3C),
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '🎄 JES Tyre Care\nChristmas Giveaway!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      color: Color(0xFFF8F4EC),
                      fontSize: 26,
                      fontWeight: FontWeight.w400,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Win a brand-new set of tyres this Christmas & New Year!\n\n'
                    'Visit our 25 ft recycled-tyre Christmas tree at Angamaly, '
                    'take a selfie, share on Instagram, and enter our giveaway.\n\n'
                    '🏆 Winners announced December 31st!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFFCDC9BF),
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: GestureDetector(
                      onTap: ctrl.goToEventPage,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFB08D3C), Color(0xFFD4AF37)],
                          ),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: const Center(
                          child: Text(
                            'ENTER GIVEAWAY',
                            style: TextStyle(
                              color: Color(0xFF0E1713),
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Text(
                      'Maybe later',
                      style: TextStyle(
                        color: Color(0xFF8A8A7A),
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
