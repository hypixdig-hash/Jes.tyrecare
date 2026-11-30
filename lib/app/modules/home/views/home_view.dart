import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF17382A),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // JES badge
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFB08D3C),
                  width: 1.5,
                ),
              ),
              child: const Center(
                child: Text(
                  'JES',
                  style: TextStyle(
                    color: Color(0xFFB08D3C),
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'Under Development',
              style: TextStyle(
                fontFamily: 'Georgia',
                color: Color(0xFFF8F4EC),
                fontSize: 28,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'JES Tyre Care website is coming soon.',
              style: TextStyle(
                color: Color(0xFF8A8A7A),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 40),
            // Manual CTA in case popup was dismissed
            GestureDetector(
              onTap: controller.goToEventPage,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFFB08D3C).withValues(alpha: 0.6),
                  ),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: const Text(
                  'View Christmas Giveaway 🎄',
                  style: TextStyle(
                    color: Color(0xFFB08D3C),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
