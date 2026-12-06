import 'package:flutter/material.dart';
import '../../../theme/app_colors.dart';

/// Section 04 — Giving Materials a Third Life
class ThirdLifeSection extends StatelessWidget {
  const ThirdLifeSection({super.key});

  static const List<Map<String, String>> _lives = [
    {
      'badge': 'FIRST LIFE',
      'title': 'Original Purpose',
      'desc': 'Serving safely on the road — carrying vehicles, families, and everyday journeys.',
    },
    {
      'badge': 'SECOND LIFE',
      'title': 'Art & Awareness',
      'desc': 'Transformed into the 25-foot ART OF REBIRTH installation to spark environmental conversation.',
    },
    {
      'badge': 'THIRD LIFE',
      'title': 'Recycling & Practical Reuse',
      'desc': 'Processed into rubber granules, crumb rubber, and recycled products through certified agencies.',
    },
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
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 56),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'GIVING MATERIALS A THIRD LIFE',
                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Don\'t End the Journey. Give It a Third Life.',
                  style: TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 28, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 28),
                isMobile
                    ? Column(
                        children: _lives
                            .map((l) => Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: _LifeCard(badge: l['badge']!, title: l['title']!, desc: l['desc']!),
                                ))
                            .toList(),
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(_lives.length, (i) {
                          final l = _lives[i];
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: i < _lives.length - 1 ? 18 : 0),
                              child: _LifeCard(badge: l['badge']!, title: l['title']!, desc: l['desc']!),
                            ),
                          );
                        }),
                      ),
                const SizedBox(height: 24),
                isMobile
                    ? const Column(
                        children: [
                          _ReuseDetailCard(
                            eyebrow: 'END-OF-LIFE TYRES',
                            body: 'Collected, segregated, and inspected for suitable reuse or responsible processing '
                                'through appropriate recycling agencies into rubber granules, crumb rubber, and recycled rubber products.',
                          ),
                          SizedBox(height: 16),
                          _ReuseDetailCard(
                            eyebrow: 'STEEL STRUCTURE REUSE',
                            body: 'The steel frame built for the 25-foot tree is planned to be dismantled, inspected, '
                                'and reused for constructing TYRECARE\'s next tyre shop outlet, subject to structural suitability and engineering approval.',
                          ),
                        ],
                      )
                    : const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _ReuseDetailCard(
                              eyebrow: 'END-OF-LIFE TYRES',
                              body: 'Collected, segregated, and inspected for suitable reuse or responsible processing '
                                  'through appropriate recycling agencies into rubber granules, crumb rubber, and recycled rubber products.',
                            ),
                          ),
                          SizedBox(width: 18),
                          Expanded(
                            child: _ReuseDetailCard(
                              eyebrow: 'STEEL STRUCTURE REUSE',
                              body: 'The steel frame built for the 25-foot tree is planned to be dismantled, inspected, '
                                  'and reused for constructing TYRECARE\'s next tyre shop outlet, subject to structural suitability and engineering approval.',
                            ),
                          ),
                        ],
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LifeCard extends StatelessWidget {
  final String badge;
  final String title;
  final String desc;

  const _LifeCard({required this.badge, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 3,
            width: 36,
            color: AppColors.primary,
          ),
          const SizedBox(height: 14),
          Text(
            badge,
            style: const TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.6),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 18, fontWeight: FontWeight.w400),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.55),
          ),
        ],
      ),
    );
  }
}

class _ReuseDetailCard extends StatelessWidget {
  final String eyebrow;
  final String body;

  const _ReuseDetailCard({required this.eyebrow, required this.body});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            eyebrow,
            style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.4),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.6),
          ),
        ],
      ),
    );
  }
}

/// Section 05 — Tyres and Nature
class TyresAndNatureSection extends StatelessWidget {
  const TyresAndNatureSection({super.key});

  static const List<Map<String, dynamic>> _pillars = [
    {
      'icon': Icons.eco_outlined,
      'title': 'Environmental Responsibility',
      'desc': 'Irresponsible tyre dumping harms soil, waterways, and local ecosystems. Discarded tyres must be handled responsibly.',
    },
    {
      'icon': Icons.autorenew_outlined,
      'title': 'Creative Transformation',
      'desc': 'Waste materials can inspire public art, architectural thinking, and environmental innovation.',
    },
    {
      'icon': Icons.recycling_outlined,
      'title': 'Sustainable Resource Utilisation',
      'desc': 'Through proper collection, material recovery, and agency recycling, tyres continue providing value.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 760;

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
                  'TYRES AND NATURE',
                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Why responsible tyre recovery matters',
                  style: TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 28, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 28),
                isMobile
                    ? Column(
                        children: _pillars
                            .map((p) => Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: _NatureCard(
                                    icon: p['icon'] as IconData,
                                    title: p['title'] as String,
                                    desc: p['desc'] as String,
                                  ),
                                ))
                            .toList(),
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: List.generate(_pillars.length, (i) {
                          final p = _pillars[i];
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: i < _pillars.length - 1 ? 18 : 0),
                              child: _NatureCard(
                                icon: p['icon'] as IconData,
                                title: p['title'] as String,
                                desc: p['desc'] as String,
                              ),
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

class _NatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;

  const _NatureCard({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 17, fontWeight: FontWeight.w400),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.55),
          ),
        ],
      ),
    );
  }
}

/// Sections 06 & 07 — Artists Behind TYRE REBORN & Youth Environmental Movement
class ArtistsAndMovementSection extends StatelessWidget {
  const ArtistsAndMovementSection({super.key});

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
            child: isMobile
                ? const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _MovementBlock(
                        eyebrow: 'ARTISTS BEHIND ART OF REBIRTH',
                        title: 'Crafted by hands & vision',
                        body: 'ART OF REBIRTH brings together creative minds, fabricators, and designers turning '
                            'discarded rubber into a 25-foot architectural landmark. Individual artist profiles '
                            'and photographs are being added as confirmations are finalised.',
                      ),
                      SizedBox(height: 32),
                      _MovementBlock(
                        eyebrow: 'YOUTH ENVIRONMENTAL MOVEMENT',
                        title: 'Collective creative responsibility',
                        body: 'More than an installation, this initiative unites artists, youth, and the local '
                            'community around recycling education, creative environmental solutions, and collective '
                            'action for cleaner surroundings.',
                      ),
                    ],
                  )
                : const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _MovementBlock(
                          eyebrow: 'ARTISTS BEHIND ART OF REBIRTH',
                          title: 'Crafted by hands & vision',
                          body: 'ART OF REBIRTH brings together creative minds, fabricators, and designers turning '
                              'discarded rubber into a 25-foot architectural landmark. Individual artist profiles '
                              'and photographs are being added as confirmations are finalised.',
                        ),
                      ),
                      SizedBox(width: 48),
                      Expanded(
                        child: _MovementBlock(
                          eyebrow: 'YOUTH ENVIRONMENTAL MOVEMENT',
                          title: 'Collective creative responsibility',
                          body: 'More than an installation, this initiative unites artists, youth, and the local '
                              'community around recycling education, creative environmental solutions, and collective '
                              'action for cleaner surroundings.',
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _MovementBlock extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String body;

  const _MovementBlock({required this.eyebrow, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: const TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          style: const TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 24, fontWeight: FontWeight.w400),
        ),
        const SizedBox(height: 12),
        Text(
          body,
          style: const TextStyle(color: AppColors.textMuted, fontSize: 14, height: 1.65),
        ),
      ],
    );
  }
}

/// Section 08 — Tributes and Appreciation
class TributesSection extends StatelessWidget {
  const TributesSection({super.key});

  static const List<Map<String, String>> _tributes = [
    {
      'group': 'ARTISTS & CREATORS',
      'note': 'For their creativity, dedication, and artistic transformation of scrap tyres into art.',
    },
    {
      'group': 'TYRECARE STAFF',
      'note': 'A heartfelt tribute to our team for their selfless hard work and commitment across 10 years in Angamaly.',
    },
    {
      'group': 'CO-COMPETITORS & COMMUNITY',
      'note': 'Recognising fellow contributors, participants, and community supporters who stood behind the initiative.',
    },
    {
      'group': 'TYRE RECYCLING AGENCIES',
      'note': 'Thanked for valuable technical knowledge, guidance, and responsible end-of-life recycling expertise.',
    },
    {
      'group': 'DIGITAL MARKETING TEAM',
      'note': 'Appreciated for communicating the project vision, building awareness, and reaching a wider audience.',
    },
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
                  'TRIBUTES & APPRECIATION',
                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Everyone who made ART OF REBIRTH possible',
                  style: TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 28, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 28),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cardWidth = isMobile ? constraints.maxWidth : (constraints.maxWidth - 20) / 2;
                    return Wrap(
                      spacing: 20,
                      runSpacing: 16,
                      children: _tributes
                          .map((t) => SizedBox(
                                width: cardWidth,
                                child: Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: AppColors.surface,
                                    borderRadius: BorderRadius.circular(4),
                                    border: Border.all(color: AppColors.border, width: 1),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        t['group']!,
                                        style: const TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.6),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        t['note']!,
                                        style: const TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.55),
                                      ),
                                    ],
                                  ),
                                ),
                              ))
                          .toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Section 10 — Recognition and Achievements
class RecognitionSection extends StatelessWidget {
  const RecognitionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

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
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 40),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Icon(Icons.workspace_premium_outlined, color: AppColors.primary),
                ),
                const SizedBox(width: 18),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'RECOGNITION & ACHIEVEMENTS',
                        style: TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Official record attempt & recognition details will be updated upon certification.',
                        style: TextStyle(color: AppColors.textMuted, fontSize: 14, height: 1.5),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
