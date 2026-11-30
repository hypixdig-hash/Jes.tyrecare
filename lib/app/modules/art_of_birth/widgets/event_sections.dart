import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../theme/app_colors.dart';
import '../controllers/art_of_birth_controller.dart';
import 'tyre_tree_graphic.dart';

class EventTopBar extends StatelessWidget {
  final VoidCallback onRsvpPressed;

  const EventTopBar({super.key, required this.onRsvpPressed});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 640;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 16),
            child: Row(
              children: [
                // Stand-in JES circular badge (to be replaced with official logo)
                Container(
                  width: 34,
                  height: 34,
                  decoration: const BoxDecoration(color: AppColors.text, shape: BoxShape.circle),
                  child: const Center(
                    child: Text(
                      'JES',
                      style: TextStyle(color: AppColors.surface, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 0.8),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    'JES TYRE CARE x MAYINARC',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: AppColors.text, fontSize: isMobile ? 11 : 12, fontWeight: FontWeight.w700, letterSpacing: 1.4),
                  ),
                ),
                const Spacer(),
                _PrimaryActionButton(label: 'RSVP', onTap: onRsvpPressed, padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class EventHeroSection extends StatelessWidget {
  final VoidCallback onReservePressed;

  const EventHeroSection({super.key, required this.onReservePressed});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 820;

    return Container(
      width: double.infinity,
      color: AppColors.background,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: isMobile ? 44 : 68),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeroCopy(isMobile: true, onReservePressed: onReservePressed),
                      const SizedBox(height: 44),
                      const Center(child: TyreTreeGraphic(width: 210, height: 245)),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 6, child: _HeroCopy(isMobile: false, onReservePressed: onReservePressed)),
                      const SizedBox(width: 48),
                      const Expanded(flex: 4, child: Center(child: TyreTreeGraphic(width: 250, height: 290))),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  final bool isMobile;
  final VoidCallback onReservePressed;

  const _HeroCopy({required this.isMobile, required this.onReservePressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'ART OF REBIRTH  ·  10 YEARS AT ANGAMALY',
          style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
        ),
        const SizedBox(height: 18),
        Text(
          'A 25-foot Christmas\ntree, made from\nrecycled tyres',
          style: TextStyle(
            fontFamily: 'Georgia',
            color: AppColors.text,
            fontSize: isMobile ? 34 : 46,
            fontWeight: FontWeight.w400,
            height: 1.15,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 480),
          child: Text(
            'Waste turned into art — standing in front of our Angamaly outlet. '
            'Celebrate 10 years of JES Tyre Care x MAYINARC and stand a chance '
            'to win a brand-new set of tyres for your car!',
            style: TextStyle(color: AppColors.textMuted, fontSize: 16, height: 1.65),
          ),
        ),
        const SizedBox(height: 32),
        _PrimaryActionButton(label: 'Enter Giveaway', onTap: onReservePressed, padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 15)),
      ],
    );
  }
}

class EventStatsStrip extends StatelessWidget {
  const EventStatsStrip({super.key});

  static const List<Map<String, String>> _stats = [
    {'label': 'HEIGHT', 'value': '25 ft'},
    {'label': 'MILESTONE', 'value': '10 Years'},
    {'label': 'WINNERS', 'value': 'Dec 31'},
    {'label': 'VENUE', 'value': 'JES Tyre Care, Angamaly'},
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 640;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border.symmetric(horizontal: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 28),
            child: isMobile
                ? Wrap(
                    spacing: 24,
                    runSpacing: 20,
                    children: _stats
                        .map(
                          (s) => SizedBox(
                            width: (width - 64) / 2,
                            child: _StatTile(label: s['label']!, value: s['value']!),
                          ),
                        )
                        .toList(),
                  )
                : Row(
                    children: _stats
                        .map(
                          (s) => Expanded(
                            child: _StatTile(label: s['label']!, value: s['value']!),
                          ),
                        )
                        .toList(),
                  ),
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;

  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.textMuted, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.5),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 22, fontWeight: FontWeight.w400),
        ),
      ],
    );
  }
}

class EventProcessSection extends StatelessWidget {
  const EventProcessSection({super.key});

  static const List<Map<String, String>> _steps = [
    {'num': '01', 'title': 'Collect'},
    {'num': '02', 'title': 'Build'},
    {'num': '03', 'title': 'Illuminate'},
    {'num': '04', 'title': 'Unveil'},
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 700;

    return Container(
      width: double.infinity,
      color: AppColors.background,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 52),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PROCESS',
                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 10),
                const Text(
                  'From scrap to structure',
                  style: TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 28, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 32),
                isMobile
                    ? Column(
                        children: _steps
                            .map(
                              (step) => Padding(
                                padding: const EdgeInsets.only(bottom: 24),
                                child: _ProcessStepCard(number: step['num']!, title: step['title']!),
                              ),
                            )
                            .toList(),
                      )
                    : Row(
                        children: List.generate(_steps.length, (i) {
                          final step = _steps[i];
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: i < _steps.length - 1 ? 24 : 0),
                              child: _ProcessStepCard(number: step['num']!, title: step['title']!),
                            ),
                          );
                        }),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProcessStepCard extends StatelessWidget {
  final String number;
  final String title;

  const _ProcessStepCard({required this.number, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(height: 3, width: double.infinity, color: AppColors.primary),
        const SizedBox(height: 14),
        Text(
          number,
          style: const TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.0),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 18, fontWeight: FontWeight.w400),
        ),
      ],
    );
  }
}

class EventGiveawaySection extends StatelessWidget {
  const EventGiveawaySection({super.key});

  static const List<Map<String, String>> _steps = [
    {'num': '01', 'title': 'Follow @jes.tyrecare', 'desc': 'Follow our official Instagram page to enter and stay updated.'},
    {
      'num': '02',
      'title': 'Download & Share',
      'desc': 'Download our ART OF REBIRTH tree photo and share it on your WhatsApp Status or Instagram Story.',
    },
    {'num': '03', 'title': 'Take a Selfie & Tag', 'desc': 'Visit our Angamaly outlet, take a selfie with the 25-ft tree, and tag @jes.tyrecare.'},
    {'num': '04', 'title': 'Winners on Dec 31', 'desc': 'Winners announced on December 31st — start the new year on fresh tyres!'},
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 760;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border.symmetric(horizontal: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 52),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'CHRISTMAS & NEW YEAR GIVEAWAY',
                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Win a brand-new set of tyres for your car',
                  style: TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 28, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 10),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 620),
                  child: Text(
                    'We are also celebrating 10 years at our Angamaly outlet. Thank you for trusting us! '
                    'Follow the steps below to participate:',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 14, height: 1.6),
                  ),
                ),
                const SizedBox(height: 32),
                isMobile
                    ? Column(
                        children: _steps
                            .map(
                              (step) => Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: _GiveawayStepCard(number: step['num']!, title: step['title']!, description: step['desc']!),
                              ),
                            )
                            .toList(),
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(_steps.length, (i) {
                          final step = _steps[i];
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: i < _steps.length - 1 ? 18 : 0),
                              child: _GiveawayStepCard(number: step['num']!, title: step['title']!, description: step['desc']!),
                            ),
                          );
                        }),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GiveawayStepCard extends StatelessWidget {
  final String number;
  final String title;
  final String description;

  const _GiveawayStepCard({required this.number, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            number,
            style: const TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.0),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 17, fontWeight: FontWeight.w400),
          ),
          const SizedBox(height: 8),
          Text(description, style: const TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.55)),
        ],
      ),
    );
  }
}

class EventCreditsSection extends StatelessWidget {
  const EventCreditsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 680;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border.symmetric(horizontal: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 44),
            child: isMobile
                ? const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _CreditBlock(eyebrow: 'CLIENT', name: 'JES Tyre Care', tagline: '10 Years in Angamaly  ·  Tyres  ·  Alloys  ·  Alignment'),
                      SizedBox(height: 32),
                      _CreditBlock(eyebrow: 'DESIGN', name: 'MAYINARC', tagline: 'Design  ·  Architecture  ·  Innovation'),
                    ],
                  )
                : const Row(
                    children: [
                      Expanded(
                        child: _CreditBlock(
                          eyebrow: 'CLIENT',
                          name: 'JES Tyre Care',
                          tagline: '10 Years in Angamaly  ·  Tyres  ·  Alloys  ·  Alignment',
                        ),
                      ),
                      SizedBox(width: 48),
                      Expanded(
                        child: _CreditBlock(eyebrow: 'DESIGN', name: 'MAYINARC', tagline: 'Design  ·  Architecture  ·  Innovation'),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _CreditBlock extends StatelessWidget {
  final String eyebrow;
  final String name;
  final String tagline;

  const _CreditBlock({required this.eyebrow, required this.name, required this.tagline});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: const TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.8),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: const TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 22, fontWeight: FontWeight.w400),
        ),
        const SizedBox(height: 6),
        Text(tagline, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
      ],
    );
  }
}

class EventGallerySection extends StatelessWidget {
  const EventGallerySection({super.key});

  static const List<Map<String, dynamic>> _items = [
    {'label': 'Build photos', 'icon': Icons.photo_library_outlined},
    {'label': 'Design render', 'icon': Icons.architecture_outlined},
    {'label': 'Event video', 'icon': Icons.play_circle_outline},
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return Container(
      width: double.infinity,
      color: AppColors.background,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 52),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'GALLERY',
                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 20),
                isMobile
                    ? Column(
                        children: _items
                            .map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: _GalleryPlaceholderCard(label: item['label'] as String, icon: item['icon'] as IconData),
                              ),
                            )
                            .toList(),
                      )
                    : Row(
                        children: List.generate(_items.length, (i) {
                          final item = _items[i];
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: i < _items.length - 1 ? 20 : 0),
                              child: _GalleryPlaceholderCard(label: item['label'] as String, icon: item['icon'] as IconData),
                            ),
                          );
                        }),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GalleryPlaceholderCard extends StatelessWidget {
  final String label;
  final IconData icon;

  const _GalleryPlaceholderCard({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.galleryPlaceholder,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 26, color: AppColors.textMuted.withValues(alpha: 0.7)),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

class EventRsvpSection extends GetView<ArtOfBirthController> {
  const EventRsvpSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return Container(
      width: double.infinity,
      color: AppColors.primary,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 56),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'GIVEAWAY ENTRY FORM',
                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Join us & enter the giveaway',
                  style: TextStyle(fontFamily: 'Georgia', color: AppColors.surface, fontSize: 28, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 10),
                Text(
                  'Fill in your details below to register your participation. Winners announced on December 31st!',
                  style: TextStyle(color: AppColors.surface.withValues(alpha: 0.78), fontSize: 14),
                ),
                const SizedBox(height: 28),
                Obx(() {
                  if (controller.isSubmitted.value) {
                    return _RsvpConfirmation(
                      participantName: controller.nameController.text.trim(),
                      instagramHandle: controller.instagramController.text.trim(),
                      onReset: controller.resetRsvp,
                    );
                  }
                  return Form(
                    key: controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isMobile) ...[
                          _RsvpInput(controller: controller.nameController, hint: 'Full Name *'),
                          const SizedBox(height: 12),
                          _RsvpInput(controller: controller.contactController, hint: 'Phone / WhatsApp Number *'),
                          const SizedBox(height: 12),
                          _RsvpInput(controller: controller.instagramController, hint: 'Instagram Handle (e.g. @username) *'),
                          const SizedBox(height: 12),
                          _RsvpInput(controller: controller.vehicleController, hint: 'Car / Vehicle Model (optional)', requiredField: false),
                        ] else ...[
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: _RsvpInput(controller: controller.nameController, hint: 'Full Name *'),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: _RsvpInput(controller: controller.contactController, hint: 'Phone / WhatsApp Number *'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: _RsvpInput(controller: controller.instagramController, hint: 'Instagram Handle (e.g. @username) *'),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: _RsvpInput(
                                  controller: controller.vehicleController,
                                  hint: 'Car / Vehicle Model (optional)',
                                  requiredField: false,
                                ),
                              ),
                            ],
                          ),
                        ],
                        const SizedBox(height: 18),
                        // Participation checklist confirmation
                        InkWell(
                          onTap: () => controller.toggleAgreed(!controller.agreedToRules.value),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Checkbox(
                                value: controller.agreedToRules.value,
                                onChanged: controller.toggleAgreed,
                                activeColor: AppColors.accent,
                                checkColor: AppColors.surface,
                                side: BorderSide(color: AppColors.surface.withValues(alpha: 0.65), width: 1.5),
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  'I follow @jes.tyrecare and have shared the ART OF REBIRTH photo / selfie tagging @jes.tyrecare.',
                                  style: TextStyle(color: AppColors.surface.withValues(alpha: 0.9), fontSize: 13, height: 1.4),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (controller.showRulesError.value)
                          const Padding(
                            padding: EdgeInsets.only(left: 12, top: 4),
                            child: Text(
                              'Please confirm you have completed the giveaway steps.',
                              style: TextStyle(color: Color(0xFFFFCDD2), fontSize: 12),
                            ),
                          ),
                        if (controller.submitFailed.value)
                          const Padding(
                            padding: EdgeInsets.only(left: 12, top: 6),
                            child: Text(
                              'Could not submit right now. Please check your connection and try again.',
                              style: TextStyle(color: Color(0xFFFFCDD2), fontSize: 12),
                            ),
                          ),
                        const SizedBox(height: 22),
                        SizedBox(
                          width: isMobile ? double.infinity : 220,
                          child: _AccentSubmitButton(
                            label: controller.isSubmitting.value ? 'Submitting...' : 'Submit Entry',
                            onTap: controller.isSubmitting.value ? null : controller.submitRsvp,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RsvpInput extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool requiredField;

  const _RsvpInput({required this.controller, required this.hint, this.requiredField = true});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: AppColors.surface, fontSize: 14),
      validator: (value) {
        if (requiredField && (value == null || value.trim().isEmpty)) {
          return 'Required';
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.surface.withValues(alpha: 0.55), fontSize: 14),
        filled: true,
        fillColor: AppColors.primaryLight.withValues(alpha: 0.45),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(3),
          borderSide: BorderSide(color: AppColors.surface.withValues(alpha: 0.35)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(3),
          borderSide: const BorderSide(color: AppColors.accent, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(3),
          borderSide: const BorderSide(color: Color(0xFFFF8A80)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(3),
          borderSide: const BorderSide(color: Color(0xFFFF8A80)),
        ),
        errorStyle: const TextStyle(color: Color(0xFFFFCDD2), fontSize: 11),
      ),
    );
  }
}

class _RsvpConfirmation extends StatelessWidget {
  final String participantName;
  final String instagramHandle;
  final VoidCallback onReset;

  const _RsvpConfirmation({required this.participantName, required this.instagramHandle, required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.primaryLight.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.check_circle_outline, color: AppColors.accent, size: 28),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  'You\'re entered, $participantName ($instagramHandle)! '
                  'Good luck — winners will be announced on December 31st. '
                  'Start the new year on fresh tyres! 🛞',
                  style: const TextStyle(color: AppColors.surface, fontSize: 14, height: 1.5),
                ),
              ),
              TextButton(
                onPressed: onReset,
                child: const Text('New entry', style: TextStyle(color: AppColors.accent, fontSize: 12)),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(3),
              border: Border.all(color: AppColors.accent.withValues(alpha: 0.5)),
            ),
            child: const Row(
              children: [
                Icon(Icons.download_rounded, color: AppColors.accent, size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Your "Art Of Rebirth" poster is downloading to your device — '
                    'share it on your WhatsApp Status or Instagram Story and tag @jes.tyrecare to increase your chances! 🎄',
                    style: TextStyle(color: AppColors.surface, fontSize: 13, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EventFooter extends StatelessWidget {
  const EventFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 640;

    return Container(
      width: double.infinity,
      color: AppColors.footerDark,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 28),
            child: Text(
              'JES Tyre Care  ·  Karukutty, TB Junction, SNDP Junction, Angamaly  ·  @jes.tyrecare',
              style: TextStyle(color: AppColors.surface.withValues(alpha: 0.65), fontSize: 12, letterSpacing: 0.3),
            ),
          ),
        ),
      ),
    );
  }
}

class _PrimaryActionButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final EdgeInsets padding;

  const _PrimaryActionButton({required this.label, required this.onTap, required this.padding});

  @override
  State<_PrimaryActionButton> createState() => _PrimaryActionButtonState();
}

class _PrimaryActionButtonState extends State<_PrimaryActionButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: widget.padding,
          decoration: BoxDecoration(color: _hovered ? AppColors.primaryLight : AppColors.primary, borderRadius: BorderRadius.circular(3)),
          child: Text(
            widget.label,
            style: const TextStyle(color: AppColors.surface, fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 0.5),
          ),
        ),
      ),
    );
  }
}

class _AccentSubmitButton extends StatefulWidget {
  final String label;
  final VoidCallback? onTap;

  const _AccentSubmitButton({required this.label, required this.onTap});

  @override
  State<_AccentSubmitButton> createState() => _AccentSubmitButtonState();
}

class _AccentSubmitButtonState extends State<_AccentSubmitButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return MouseRegion(
      cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 16),
          decoration: BoxDecoration(
            color: !enabled ? AppColors.accent.withValues(alpha: 0.6) : (_hovered ? AppColors.accent.withValues(alpha: 0.9) : AppColors.accent),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Center(
            child: Text(
              widget.label,
              style: const TextStyle(color: AppColors.surface, fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 0.5),
            ),
          ),
        ),
      ),
    );
  }
}
