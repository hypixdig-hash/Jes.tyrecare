import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../data/services/external_link.dart';
import '../../../data/services/poster_download.dart';
import '../../../routes/app_pages.dart';
import '../../../theme/app_colors.dart';
import '../controllers/art_of_birth_controller.dart';
import 'scroll_reveal.dart';
import 'tyre_tree_embed.dart';

const String _kInstagramUrl = 'https://www.instagram.com/jes.tyrecare?hvrq=Mzc0bjFjZDFjMzU5';
const String _kKarukuttyMapUrl = 'https://share.google/MsbTLtyLMzJe9SIcY';
const String _kSndpMapUrl = 'https://share.google/JzwfByxOGV4fytI8n';

class EventTopBar extends StatefulWidget {
  final String activeRoute;
  final VoidCallback onRsvpPressed;
  final VoidCallback? onHomePressed;
  final VoidCallback? onJourneyPressed;
  final VoidCallback? onCampaignPressed;
  final VoidCallback? onThirdLifePressed;
  final VoidCallback? onGalleryPressed;

  const EventTopBar({
    super.key,
    this.activeRoute = Routes.ART_OF_BIRTH,
    required this.onRsvpPressed,
    this.onHomePressed,
    this.onJourneyPressed,
    this.onCampaignPressed,
    this.onThirdLifePressed,
    this.onGalleryPressed,
  });

  @override
  State<EventTopBar> createState() => _EventTopBarState();
}

class _EventTopBarState extends State<EventTopBar> {
  bool _mobileMenuOpen = false;

  void _navigate(String route) {
    if (_mobileMenuOpen) {
      setState(() => _mobileMenuOpen = false);
    }
    if (widget.activeRoute == route) return;
    Get.offNamed(route);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 640;
    final showNavLinks = width >= 960;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 1)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1140),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 14),
                child: Row(
                  children: [
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: widget.onHomePressed ?? () => _navigate(Routes.ART_OF_BIRTH),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              clipBehavior: Clip.antiAlias,
                              decoration: const BoxDecoration(color: AppColors.text, shape: BoxShape.circle),
                              child: Image.asset('assets/images/image.png', fit: BoxFit.contain),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              isMobile ? 'JES' : 'JES TYRE CARE',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: AppColors.text, fontSize: isMobile ? 11 : 12, fontWeight: FontWeight.w700, letterSpacing: 1.4),
                            ),
                            Text(
                              ' x ',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColors.accent,
                                fontSize: isMobile ? 11 : 12,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.4,
                              ),
                            ),
                            Text(
                              'MAYINARC',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(color: AppColors.text, fontSize: isMobile ? 11 : 12, fontWeight: FontWeight.w700, letterSpacing: 1.4),
                            ),
                            const SizedBox(width: 8),
                            Image.asset('assets/images/mayinarc_logo.png', height: 26, fit: BoxFit.contain),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (showNavLinks) ...[
                      _TopNavLink(
                        label: 'Home',
                        isActive: widget.activeRoute == Routes.ART_OF_BIRTH,
                        onTap: widget.onHomePressed ?? () => _navigate(Routes.ART_OF_BIRTH),
                      ),
                      _TopNavLink(
                        label: 'Journey',
                        isActive: widget.activeRoute == Routes.ART_OF_BIRTH_JOURNEY,
                        onTap: widget.onJourneyPressed ?? () => _navigate(Routes.ART_OF_BIRTH_JOURNEY),
                      ),
                      _TopNavLink(
                        label: 'Gallery',
                        isActive: widget.activeRoute == Routes.ART_OF_BIRTH_GALLERY,
                        onTap: widget.onGalleryPressed ?? () => _navigate(Routes.ART_OF_BIRTH_GALLERY),
                      ),
                      _TopNavLink(
                        label: 'Third Life',
                        isActive: widget.activeRoute == Routes.ART_OF_BIRTH_THIRD_LIFE,
                        onTap: widget.onThirdLifePressed ?? () => _navigate(Routes.ART_OF_BIRTH_THIRD_LIFE),
                      ),
                      _TopNavLink(
                        label: 'Contact',
                        isActive: widget.activeRoute == Routes.ART_OF_BIRTH_CONTACT,
                        onTap: () => _navigate(Routes.ART_OF_BIRTH_CONTACT),
                      ),
                      const SizedBox(width: 12),
                    ],
                    _ProminentGiveawayButton(label: 'Giveaway', onTap: widget.onRsvpPressed, compact: isMobile),
                    if (!showNavLinks) ...[
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: () => setState(() => _mobileMenuOpen = !_mobileMenuOpen),
                        icon: Icon(_mobileMenuOpen ? Icons.close : Icons.menu, color: AppColors.primary, size: 24),
                        tooltip: 'Menu',
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          if (!showNavLinks)
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              child: _mobileMenuOpen
                  ? Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: AppColors.background,
                        border: Border(top: BorderSide(color: AppColors.border, width: 1)),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _mobileMenuItem(Routes.ART_OF_BIRTH, 'Home'),
                          _mobileMenuItem(Routes.ART_OF_BIRTH_JOURNEY, 'Journey'),
                          _mobileMenuItem(Routes.ART_OF_BIRTH_GALLERY, 'Gallery'),
                          _mobileMenuItem(Routes.ART_OF_BIRTH_THIRD_LIFE, 'Third Life'),
                          _mobileMenuItem(Routes.ART_OF_BIRTH_CONTACT, 'Contact'),
                          _mobileMenuItem(Routes.ART_OF_BIRTH_PARTICIPATE, 'Giveaway'),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
        ],
      ),
    );
  }

  Widget _mobileMenuItem(String route, String label) {
    final isActive = widget.activeRoute == route;
    return InkWell(
      onTap: () => _navigate(route),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        child: Row(
          children: [
            if (isActive)
              Container(
                width: 6,
                height: 6,
                margin: const EdgeInsets.only(right: 10),
                decoration: const BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
              ),
            Text(
              label,
              style: TextStyle(
                color: isActive ? AppColors.primary : AppColors.text,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopNavLink extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TopNavLink({required this.label, this.isActive = false, required this.onTap});

  @override
  State<_TopNavLink> createState() => _TopNavLinkState();
}

class _TopNavLinkState extends State<_TopNavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final highlighted = widget.isActive || _hovered;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: widget.isActive ? AppColors.accent : Colors.transparent, width: 2)),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              color: highlighted ? AppColors.primary : AppColors.textMuted,
              fontSize: 13,
              fontWeight: widget.isActive ? FontWeight.w700 : (_hovered ? FontWeight.w600 : FontWeight.w500),
            ),
          ),
        ),
      ),
    );
  }
}

class EventHeroSection extends StatelessWidget {
  final VoidCallback onReservePressed;
  final VoidCallback onExplorePressed;
  final VoidCallback onJourneyPressed;

  const EventHeroSection({super.key, required this.onReservePressed, required this.onExplorePressed, required this.onJourneyPressed});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 820;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.footerDark, AppColors.primary, AppColors.primaryLight],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: isMobile ? 36 : 52),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeroCopy(
                        isMobile: true,
                        onReservePressed: onReservePressed,
                        onExplorePressed: onExplorePressed,
                        onJourneyPressed: onJourneyPressed,
                      ),
                      const SizedBox(height: 24),
                      const TyreTreeEmbed(height: 460, position: 'center'),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 5,
                        child: _HeroCopy(
                          isMobile: false,
                          onReservePressed: onReservePressed,
                          onExplorePressed: onExplorePressed,
                          onJourneyPressed: onJourneyPressed,
                        ),
                      ),
                      const SizedBox(width: 24),
                      const Expanded(flex: 6, child: TyreTreeEmbed(height: 540, position: 'center')),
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
  final VoidCallback onExplorePressed;
  final VoidCallback onJourneyPressed;

  const _HeroCopy({required this.isMobile, required this.onReservePressed, required this.onExplorePressed, required this.onJourneyPressed});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 750),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(offset: Offset(0, 16 * (1 - value)), child: child),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'JES TYRE CARE × MAYINARC  ·  WASTE TO ART. TYRES TO TOMORROW.',
            style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
          ),
          const SizedBox(height: 18),
          Text(
            'ART OF REBIRTH',
            style: TextStyle(
              fontFamily: 'Georgia',
              color: AppColors.surface,
              fontSize: isMobile ? 38 : 52,
              fontWeight: FontWeight.w400,
              height: 1.1,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '25-Foot Recycled Automobile Tyre Christmas Tree',
            style: TextStyle(fontFamily: 'Georgia', color: AppColors.accent, fontSize: isMobile ? 19 : 22, fontWeight: FontWeight.w400, height: 1.3),
          ),
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              'An environmental awareness initiative by JES Tyre Care and MAYINARC — '
              'celebrating 12 years in Angamaly by turning discarded tyres into public art '
              'and giving materials a third life through responsible recycling.',
              style: TextStyle(color: AppColors.surface.withValues(alpha: 0.82), fontSize: 15, height: 1.65),
            ),
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _HeroDarkActionButton(label: 'Giveaway', onTap: onReservePressed, filled: true, icon: Icons.card_giftcard),
              _HeroDarkActionButton(label: 'Explore the Project', onTap: onExplorePressed),
              _HeroDarkActionButton(label: 'Discover the Journey', onTap: onJourneyPressed),
              _HeroDarkActionButton(
                label: 'Follow on Instagram',
                icon: Icons.camera_alt_outlined,
                onTap: () => openExternalUrl(_kInstagramUrl),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroDarkActionButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final bool filled;
  final IconData? icon;

  // ignore: unused_element_parameter
  const _HeroDarkActionButton({required this.label, required this.onTap, this.filled = false, this.icon});

  @override
  State<_HeroDarkActionButton> createState() => _HeroDarkActionButtonState();
}

class _HeroDarkActionButtonState extends State<_HeroDarkActionButton> {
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
          padding: EdgeInsets.symmetric(horizontal: widget.filled ? 24 : 18, vertical: widget.filled ? 14 : 13),
          decoration: BoxDecoration(
            gradient: widget.filled
                ? LinearGradient(
                    colors: _hovered ? const [Color(0xFFD4AE58), Color(0xFFB89440)] : const [Color(0xFFC59F49), AppColors.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
            color: widget.filled ? null : (_hovered ? AppColors.surface.withValues(alpha: 0.12) : Colors.transparent),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: widget.filled ? (_hovered ? const Color(0xFFF0D78C) : const Color(0xFFE2C374)) : AppColors.surface.withValues(alpha: 0.4),
              width: widget.filled ? 1.3 : 1.0,
            ),
            boxShadow: widget.filled
                ? [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: _hovered ? 0.55 : 0.35),
                      blurRadius: _hovered ? 18 : 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[Icon(widget.icon, size: widget.filled ? 18 : 15, color: AppColors.surface), const SizedBox(width: 8)],
              Text(
                widget.label,
                style: TextStyle(
                  color: AppColors.surface,
                  fontSize: widget.filled ? 14 : 13,
                  fontWeight: widget.filled ? FontWeight.w700 : FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
              if (widget.filled) ...[const SizedBox(width: 6), const Icon(Icons.arrow_forward_rounded, size: 15, color: AppColors.surface)],
            ],
          ),
        ),
      ),
    );
  }
}

class EventStatsStrip extends StatelessWidget {
  const EventStatsStrip({super.key});

  static const List<Map<String, String>> _stats = [
    {'label': 'HEIGHT', 'value': '25 ft'},
    {'label': 'MILESTONE', 'value': '12 Years'},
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
    {'num': '01', 'title': 'Collection'},
    {'num': '02', 'title': 'Sorting & Selection'},
    {'num': '03', 'title': 'Creative Design'},
    {'num': '04', 'title': 'Transformation'},
    {'num': '05', 'title': '25-ft Build'},
    {'num': '06', 'title': 'Exhibition'},
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 760;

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
                  'HOW WASTE CHANGES INTO ART',
                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 10),
                const Text(
                  'From scrap to structure',
                  style: TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 28, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 32),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cols = isMobile ? 2 : 3;
                    final itemWidth = (constraints.maxWidth - (cols - 1) * 20) / cols;
                    return Wrap(
                      spacing: 20,
                      runSpacing: 24,
                      children: _steps
                          .map(
                            (step) => SizedBox(
                              width: itemWidth,
                              child: _ProcessStepCard(number: step['num']!, title: step['title']!),
                            ),
                          )
                          .toList(),
                    );
                  },
                ),
                const SizedBox(height: 36),
                isMobile
                    ? const Column(
                        children: [
                          _ProcessPhotoCard(
                            assetPath: 'assets/images/process_1.jpg',
                            caption: 'Material preparation & cutting — transforming discarded tyres into structural elements.',
                          ),
                          SizedBox(height: 16),
                          _ProcessPhotoCard(
                            assetPath: 'assets/images/process_2.jpg',
                            caption: 'Collaborative fabrication — artists and craftsmen shaping the 25-foot framework.',
                          ),
                        ],
                      )
                    : const Row(
                        children: [
                          Expanded(
                            child: _ProcessPhotoCard(
                              assetPath: 'assets/images/process_1.jpg',
                              caption: 'Material preparation & cutting — transforming discarded tyres into structural elements.',
                            ),
                          ),
                          SizedBox(width: 20),
                          Expanded(
                            child: _ProcessPhotoCard(
                              assetPath: 'assets/images/process_2.jpg',
                              caption: 'Collaborative fabrication — artists and craftsmen shaping the 25-foot framework.',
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

class _ProcessPhotoCard extends StatefulWidget {
  final String assetPath;
  final String caption;
  final Alignment thumbnailAlignment;
  final bool portrait;
  final VoidCallback? onOpen;

  const _ProcessPhotoCard({
    required this.assetPath,
    required this.caption,
    this.thumbnailAlignment = Alignment.center,
    this.portrait = false,
    this.onOpen,
  });

  @override
  State<_ProcessPhotoCard> createState() => _ProcessPhotoCardState();
}

class _ProcessPhotoCardState extends State<_ProcessPhotoCard> {
  bool _hovered = false;

  void _showFullImage(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.85),
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960, maxHeight: 820),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  icon: const Icon(Icons.close, color: AppColors.surface, size: 28),
                  tooltip: 'Close',
                ),
              ),
              Flexible(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: InteractiveViewer(minScale: 1.0, maxScale: 3.0, child: Image.asset(widget.assetPath, fit: BoxFit.contain)),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.caption,
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.surface.withValues(alpha: 0.9), fontSize: 13, height: 1.4),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onOpen ?? () => _showFullImage(context),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: _hovered ? AppColors.accent : AppColors.border, width: _hovered ? 1.5 : 1),
            boxShadow: _hovered ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.1), blurRadius: 18, offset: const Offset(0, 6))] : [],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: widget.portrait ? 3 / 4 : 4 / 3,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      widget.assetPath,
                      fit: widget.portrait ? BoxFit.contain : BoxFit.cover,
                      alignment: widget.thumbnailAlignment,
                    ),
                    Positioned(
                      right: 10,
                      bottom: 10,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: _hovered ? AppColors.primary : Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(3),
                        ),
                        child: const Icon(Icons.open_in_full, color: AppColors.surface, size: 16),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Text(widget.caption, style: const TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.5)),
              ),
            ],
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

  static const List<Map<String, String>> steps = [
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
                  'TYRE RECYCLING & GIVEAWAY CAMPAIGN',
                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Don\'t Leave a Tyre Behind. Give It a Second Life.',
                  style: TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 28, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 10),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: const Text(
                    'Spot discarded automobile tyres harming nature, photograph them with their location, '
                    'or join our 12-year Angamaly celebration giveaway to win a brand-new set of tyres for your car! '
                    'Note: Collection arrangements, acceptance, and courier coordination must be confirmed with JES Tyre Care before dispatch.',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 14, height: 1.6),
                  ),
                ),
                const SizedBox(height: 32),
                isMobile
                    ? Column(
                        children: steps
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
                        children: List.generate(steps.length, (i) {
                          final step = steps[i];
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: i < steps.length - 1 ? 18 : 0),
                              child: _GiveawayStepCard(number: step['num']!, title: step['title']!, description: step['desc']!),
                            ),
                          );
                        }),
                      ),
                const SizedBox(height: 28),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _SecondaryActionButton(label: 'Download Poster', onTap: () => triggerCampaignPosterDownload()),
                    _SecondaryActionButton(label: 'Follow @jes.tyrecare on Instagram', onTap: () => openExternalUrl(_kInstagramUrl)),
                    _SecondaryActionButton(label: 'Angamaly Branch Map', onTap: () => openExternalUrl(_kSndpMapUrl)),
                    _SecondaryActionButton(label: 'Karukutty Branch Map', onTap: () => openExternalUrl(_kKarukuttyMapUrl)),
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

class _GiveawayStepCard extends StatefulWidget {
  final String number;
  final String title;
  final String description;

  const _GiveawayStepCard({required this.number, required this.title, required this.description});

  @override
  State<_GiveawayStepCard> createState() => _GiveawayStepCardState();
}

class _GiveawayStepCardState extends State<_GiveawayStepCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.translationValues(0, _hovered ? -3 : 0, 0),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _hovered ? AppColors.surface : AppColors.background,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: _hovered ? AppColors.accent : AppColors.border, width: _hovered ? 1.4 : 1),
          boxShadow: _hovered ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.08), blurRadius: 16, offset: const Offset(0, 6))] : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.number,
              style: const TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.0),
            ),
            const SizedBox(height: 8),
            Text(
              widget.title,
              style: const TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 17, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 8),
            Text(widget.description, style: const TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.55)),
          ],
        ),
      ),
    );
  }
}

class SponsorshipPartnerSection extends StatelessWidget {
  const SponsorshipPartnerSection({super.key});

  static const _heading = 'OFFICIAL CO-SPONSOR PARTNER';
  static const _credit = 'Thank you to Goodyear for helping bring ART OF REBIRTH to the community and supporting our Christmas Giveaway.';

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 680;

    return Container(
      width: double.infinity,
      color: AppColors.background,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 36),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 36, vertical: 28),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: AppColors.accent.withValues(alpha: 0.45), width: 1.2),
              ),
              child: isMobile
                  ? Column(
                      children: [
                        const Text(
                          _heading,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                        ),
                        const SizedBox(height: 14),
                        Image.asset('assets/images/goodyear_logo.png', height: 90, fit: BoxFit.contain),
                        const SizedBox(height: 10),
                        const Text(
                          _credit,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.5),
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _heading,
                                style: TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Goodyear',
                                style: TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 22, fontWeight: FontWeight.w400),
                              ),
                              SizedBox(height: 4),
                              Text(
                                _credit,
                                style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 28),
                        Image.asset('assets/images/goodyear_logo.png', height: 100, fit: BoxFit.contain),
                      ],
                    ),
            ),
          ),
        ),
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
                      _CreditBlock(
                        eyebrow: 'PRESENTED BY',
                        name: 'JES Tyre Care',
                        tagline: '12 Years in Angamaly  ·  Tyres  ·  Alloys  ·  Alignment',
                        logoAsset: 'assets/images/image.png',
                        darkLogoBg: true,
                      ),
                      SizedBox(height: 32),
                      _CreditBlock(
                        eyebrow: 'CONCEPT & DESIGN',
                        name: 'MAYINARC',
                        tagline: 'Design  ·  Architecture  ·  Innovation',
                        logoAsset: 'assets/images/mayinarc_logo.png',
                      ),
                    ],
                  )
                : const Row(
                    children: [
                      Expanded(
                        child: _CreditBlock(
                          eyebrow: 'PRESENTED BY',
                          name: 'JES Tyre Care',
                          tagline: '12 Years in Angamaly  ·  Tyres  ·  Alloys  ·  Alignment',
                          logoAsset: 'assets/images/image.png',
                          darkLogoBg: true,
                        ),
                      ),
                      SizedBox(width: 48),
                      Expanded(
                        child: _CreditBlock(
                          eyebrow: 'CONCEPT & DESIGN',
                          name: 'MAYINARC',
                          tagline: 'Design  ·  Architecture  ·  Innovation',
                          logoAsset: 'assets/images/mayinarc_logo.png',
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

class _CreditBlock extends StatelessWidget {
  final String eyebrow;
  final String name;
  final String tagline;
  final String? logoAsset;
  final bool darkLogoBg;

  const _CreditBlock({required this.eyebrow, required this.name, required this.tagline, this.logoAsset, this.darkLogoBg = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: const TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.8),
        ),
        const SizedBox(height: 12),
        if (logoAsset != null) ...[
          Container(
            height: 44,
            padding: darkLogoBg ? const EdgeInsets.symmetric(horizontal: 10, vertical: 6) : EdgeInsets.zero,
            decoration: darkLogoBg ? BoxDecoration(color: AppColors.text, borderRadius: BorderRadius.circular(4)) : null,
            child: Image.asset(logoAsset!, height: 34, fit: BoxFit.contain),
          ),
          const SizedBox(height: 10),
        ],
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

class EventGallerySection extends StatefulWidget {
  const EventGallerySection({super.key});

  @override
  State<EventGallerySection> createState() => _EventGallerySectionState();
}

class _EventGallerySectionState extends State<EventGallerySection> {
  static const _finishedTreeStage = 'Finished Tree';
  String _selectedStage = 'All';
  bool _finishedTreeRevealed = false;

  static const List<Map<String, String>> _stages = [
    {'id': 'Planning', 'num': '01', 'title': 'Planning', 'subtitle': 'Architectural layout, wooden jigs, and material sorting.'},
    {'id': 'Making', 'num': '02', 'title': 'Making', 'subtitle': 'Cutting, drilling, strapping tyre leaves, and welding steel rings.'},
    {
      'id': _finishedTreeStage,
      'num': '03',
      'title': 'The Finished Tree',
      'subtitle': 'The completed ART OF REBIRTH installation lit up at night.',
    },
  ];

  static const List<Map<String, dynamic>> _photos = [
    // 01. Planning
    {
      'stage': 'Planning',
      'asset': 'assets/images/making_22.jpg',
      'caption': 'Team briefing — reviewing the wooden leaf jig beside stacked scrap tyres.',
      'align': Alignment(0.0, -0.2),
    },
    {
      'stage': 'Planning',
      'asset': 'assets/images/making_1.jpg',
      'caption': 'Planning & architectural review — mapping the 25-foot tyre leaf layout.',
      'align': Alignment(0.0, -0.1),
    },
    {
      'stage': 'Planning',
      'asset': 'assets/images/making_11.jpg',
      'caption': 'On-site coordination — planning next assembly steps together.',
      'align': Alignment(0.0, -0.2),
    },
    {
      'stage': 'Planning',
      'asset': 'assets/images/making_14.jpg',
      'caption': 'Template prep — aligning wooden jigs before batch cutting.',
      'align': Alignment(0.0, -0.25),
    },
    {
      'stage': 'Planning',
      'asset': 'assets/images/making_18.jpg',
      'caption': 'Workshop yard — hundreds of cut scrap tyres sorted for the build.',
      'align': Alignment.center,
    },

    // 02. Making
    {
      'stage': 'Making',
      'asset': 'assets/images/making_10.jpg',
      'caption': 'Chop-saw cutting — sizing discarded tyre sections to spec.',
      'align': Alignment(0.0, -0.05),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_12.jpg',
      'caption': 'Precision inspection — checking cut tyre treads at the saw.',
      'align': Alignment(0.0, -0.3),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_13.jpg',
      'caption': 'Hand marking — measuring individual tyre leaves for clean symmetry.',
      'align': Alignment(0.0, -0.1),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_17.jpg',
      'caption': 'Jig fabrication — sawing custom wooden fixtures for leaf cuts.',
      'align': Alignment(0.0, -0.25),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_2.jpg',
      'caption': 'Precision cutting — shaping jigs and mounting templates together.',
      'align': Alignment(0.0, -0.05),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_19.jpg',
      'caption': 'Teamwork — shaping and fastening templates side by side.',
      'align': Alignment(0.0, -0.1),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_5.jpg',
      'caption': 'Drilling tyre leaves — preparing hundreds of cut scrap tyre pieces.',
      'align': Alignment(0.0, -0.15),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_6.jpg',
      'caption': 'Strapping & fastening — assembling tyre-leaf strips by hand.',
      'align': Alignment(0.0, -0.35),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_7.jpg',
      'caption': 'Tiered tyre-leaf rows — ready to wrap the 25-foot structure.',
      'align': Alignment.center,
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_15.jpg',
      'caption': 'Ring shaping — bending and hammering steel frame bands.',
      'align': Alignment(0.0, -0.3),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_3.jpg',
      'caption': 'Steel fabrication — welding the 25-foot conical framework.',
      'align': Alignment(0.0, 0.05),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_16.jpg',
      'caption': 'Height check — verifying the 25-foot steel cone dimensions.',
      'align': Alignment(0.0, -0.15),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_4.jpg',
      'caption': 'Frame alignment — inspecting and reinforcing upper steel tiers.',
      'align': Alignment(0.0, -0.25),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_21.jpg',
      'caption': 'Wrapping the cone — securing strapped tyre-leaf rows onto the frame.',
      'align': Alignment(0.0, -0.3),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_8.jpg',
      'caption': 'Night-shift mounting — securing tyre leaves onto the steel cone.',
      'align': Alignment(0.0, -0.05),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_20.jpg',
      'caption': 'Evening break — resting beside the rising tyre-leaf tower.',
      'align': Alignment(0.0, -0.3),
    },
    {
      'stage': 'Making',
      'asset': 'assets/images/making_9.jpg',
      'caption': 'Finishing touches — spray-painting the layered tyre-leaf surface.',
      'align': Alignment(0.0, 0.25),
    },
    {
      'stage': _finishedTreeStage,
      'asset': 'assets/images/finished_tree_1.jpg',
      'caption': 'The finished tyre Christmas tree lit from base to star.',
      'align': Alignment.center,
    },
    {
      'stage': _finishedTreeStage,
      'asset': 'assets/images/finished_tree_3.jpg',
      'caption': 'Red tyre leaves and green wheel ornaments on the finished tree.',
      'align': Alignment.center,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 640;
    final isTablet = width >= 640 && width < 960;
    final visibleStages = _selectedStage == 'All' ? _stages : _stages.where((s) => s['id'] == _selectedStage).toList();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final scrollController = Scrollable.maybeOf(context)?.widget.controller;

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
                  'PROJECT GALLERY',
                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 10),
                const Text(
                  'The making of ART OF REBIRTH — behind the scenes',
                  style: TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 26, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Follow the build from planning to the finished tree. Tap any photo to view full size.',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                ),
                const SizedBox(height: 22),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _StageFilterChip(label: 'All Stages', selected: _selectedStage == 'All', onTap: () => setState(() => _selectedStage = 'All')),
                    ..._stages.map(
                      (s) => _StageFilterChip(
                        label: '${s['num']} ${s['title']}',
                        selected: _selectedStage == s['id'],
                        onTap: () => setState(() => _selectedStage = s['id']!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                AnimatedSwitcher(
                  duration: reduceMotion ? Duration.zero : const Duration(milliseconds: 200),
                  layoutBuilder: (current, previous) => Stack(
                    clipBehavior: Clip.hardEdge,
                    children: [
                      for (final child in previous)
                        Positioned(left: 0, right: 0, top: 0, child: ExcludeSemantics(child: IgnorePointer(child: child))),
                      if (current != null) current,
                    ],
                  ),
                  child: Column(
                    key: ValueKey(_selectedStage),
                    children: visibleStages.map((stage) {
                      final stagePhotos = _photos.where((p) => p['stage'] == stage['id']).toList();
                      final section = Padding(
                        padding: const EdgeInsets.only(bottom: 40),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  stage['num']!,
                                  style: const TextStyle(color: AppColors.accent, fontSize: 13, fontWeight: FontWeight.w700, letterSpacing: 1.5),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  stage['title']!,
                                  style: const TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 22, fontWeight: FontWeight.w400),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(stage['subtitle']!, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
                            const SizedBox(height: 18),
                            stagePhotos.isEmpty
                                ? _StageComingSoonPlaceholder(stageTitle: stage['title']!)
                                : LayoutBuilder(
                                    builder: (context, constraints) {
                                      final cols = isMobile ? 1 : (isTablet ? 2 : 3);
                                      final cardWidth = (constraints.maxWidth - (cols - 1) * 18) / cols;
                                      return Wrap(
                                        spacing: 18,
                                        runSpacing: 18,
                                        children: stagePhotos
                                            .map(
                                              (p) => SizedBox(
                                                width: cardWidth,
                                                child: _ProcessPhotoCard(
                                                  assetPath: p['asset'] as String,
                                                  caption: p['caption'] as String,
                                                  thumbnailAlignment: p['align'] as Alignment,
                                                  portrait: stage['id'] == _finishedTreeStage,
                                                  onOpen: () => showDialog<void>(
                                                    context: context,
                                                    barrierColor: Colors.black.withValues(alpha: 0.85),
                                                    builder: (_) => _GalleryPhotoViewer(
                                                      photos: stagePhotos,
                                                      initialIndex: stagePhotos.indexOf(p),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            )
                                            .toList(),
                                      );
                                    },
                                  ),
                          ],
                        ),
                      );
                      if (stage['id'] == _finishedTreeStage && !_finishedTreeRevealed && !reduceMotion && scrollController != null) {
                        return ScrollReveal(
                          scrollController: scrollController,
                          duration: const Duration(milliseconds: 300),
                          offsetY: 8,
                          onReveal: () => _finishedTreeRevealed = true,
                          child: section,
                        );
                      }
                      return section;
                    }).toList(),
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

class _GalleryPhotoViewer extends StatefulWidget {
  final List<Map<String, dynamic>> photos;
  final int initialIndex;

  const _GalleryPhotoViewer({required this.photos, required this.initialIndex});

  @override
  State<_GalleryPhotoViewer> createState() => _GalleryPhotoViewerState();
}

class _GalleryPhotoViewerState extends State<_GalleryPhotoViewer> {
  late int _index = widget.initialIndex;
  final _transform = TransformationController();
  Offset? _swipeStart;
  Offset _swipeOffset = Offset.zero;

  void _move(int direction) {
    final next = _index + direction;
    if (next < 0 || next >= widget.photos.length) return;
    _transform.value = Matrix4.identity();
    setState(() => _index = next);
  }

  @override
  void dispose() {
    _transform.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final photo = widget.photos[_index];
    final canGoBack = _index > 0;
    final canGoForward = _index < widget.photos.length - 1;
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960, maxHeight: 820),
        child: CallbackShortcuts(
          bindings: {
            const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _move(-1),
            const SingleActivator(LogicalKeyboardKey.arrowRight): () => _move(1),
          },
          child: Focus(
            autofocus: true,
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close, color: AppColors.surface),
                    tooltip: 'Close',
                  ),
                ),
                Expanded(
                  child: InteractiveViewer(
                    key: ValueKey(_index),
                    transformationController: _transform,
                    maxScale: 3,
                    onInteractionStart: (details) {
                      _swipeOffset = Offset.zero;
                      _swipeStart = _transform.value.getMaxScaleOnAxis() == 1 && details.pointerCount == 1
                          ? details.localFocalPoint
                          : null;
                    },
                    onInteractionUpdate: (details) {
                      if (details.pointerCount != 1) _swipeStart = null;
                      final start = _swipeStart;
                      if (start != null) _swipeOffset = details.localFocalPoint - start;
                    },
                    onInteractionEnd: (_) {
                      if (_swipeStart != null && _swipeOffset.dx.abs() > 48 && _swipeOffset.dx.abs() > _swipeOffset.dy.abs()) {
                        _move(_swipeOffset.dx < 0 ? 1 : -1);
                      }
                      _swipeStart = null;
                    },
                    child: SizedBox.expand(child: Image.asset(photo['asset'] as String, fit: BoxFit.contain)),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  photo['caption'] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.surface, fontSize: 13),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: canGoBack ? () => _move(-1) : null,
                      color: AppColors.surface,
                      disabledColor: Colors.white38,
                      tooltip: 'Previous photo',
                      icon: const Icon(Icons.chevron_left),
                    ),
                    Text('${_index + 1} / ${widget.photos.length}', style: const TextStyle(color: AppColors.surface)),
                    IconButton(
                      onPressed: canGoForward ? () => _move(1) : null,
                      color: AppColors.surface,
                      disabledColor: Colors.white38,
                      tooltip: 'Next photo',
                      icon: const Icon(Icons.chevron_right),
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

class _StageComingSoonPlaceholder extends StatelessWidget {
  final String stageTitle;

  const _StageComingSoonPlaceholder({required this.stageTitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(4)),
            child: const Icon(Icons.photo_library_outlined, color: AppColors.accent, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$stageTitle photos coming soon',
                  style: const TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 16, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Space reserved — images from this stage will be added shortly.',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StageFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _StageFilterChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary : AppColors.surface,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: selected ? AppColors.primary : AppColors.border),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? AppColors.surface : AppColors.text,
              fontSize: 13,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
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
                _GiveawayFormBody(isMobile: isMobile),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Alert popup shown on initial load of [Routes.ART_OF_BIRTH], allowing the
/// visitor to complete the Giveaway Entry Form right away or close it to
/// explore the website first.
class GiveawayPopupDialog extends StatelessWidget {
  const GiveawayPopupDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 680;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 32, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppColors.accent.withValues(alpha: 0.65), width: 1.2),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.45), blurRadius: 28, offset: const Offset(0, 12))],
          ),
          clipBehavior: Clip.antiAlias,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gold top accent bar
                Container(height: 4, width: double.infinity, color: AppColors.accent),
                Padding(
                  padding: EdgeInsets.all(isMobile ? 20 : 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'CHRISTMAS & NEW YEAR GIVEAWAY',
                                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Win a brand-new set of tyres',
                                  style: TextStyle(fontFamily: 'Georgia', color: AppColors.surface, fontSize: 24, fontWeight: FontWeight.w400),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
                            icon: const Icon(Icons.close, color: AppColors.surface, size: 22),
                            tooltip: 'Close & explore site',
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Enter your details now, or close this popup to explore the ART OF REBIRTH site first.',
                        style: TextStyle(color: AppColors.surface.withValues(alpha: 0.8), fontSize: 13, height: 1.5),
                      ),
                      const SizedBox(height: 18),
                      _PopupCriteriaGrid(isMobile: isMobile),
                      const SizedBox(height: 20),
                      _GiveawayFormBody(isMobile: isMobile),
                      const SizedBox(height: 14),
                      // Align(
                      //   alignment: Alignment.centerRight,
                      //   child: TextButton(
                      //     onPressed: () => Navigator.of(context, rootNavigator: true).pop(),
                      //     child: Text(
                      //       'Explore the site first →',
                      //       style: TextStyle(
                      //         color: AppColors.surface.withValues(alpha: 0.85),
                      //         fontSize: 13,
                      //         decoration: TextDecoration.underline,
                      //         decorationColor: AppColors.surface.withValues(alpha: 0.55),
                      //       ),
                      //     ),
                      //   ),
                      // ),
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

class _PopupCriteriaGrid extends StatelessWidget {
  final bool isMobile;

  const _PopupCriteriaGrid({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    const steps = EventGiveawaySection.steps;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'GIVEAWAY CRITERIA',
          style: TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.6),
        ),
        const SizedBox(height: 10),
        if (isMobile)
          Column(
            children: steps
                .map(
                  (step) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _PopupCriteriaTile(step: step),
                  ),
                )
                .toList(),
          )
        else
          Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _PopupCriteriaTile(step: steps[0])),
                  const SizedBox(width: 10),
                  Expanded(child: _PopupCriteriaTile(step: steps[1])),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _PopupCriteriaTile(step: steps[2])),
                  const SizedBox(width: 10),
                  Expanded(child: _PopupCriteriaTile(step: steps[3])),
                ],
              ),
            ],
          ),
      ],
    );
  }
}

class _PopupCriteriaTile extends StatelessWidget {
  final Map<String, String> step;

  const _PopupCriteriaTile({required this.step});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primaryLight.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                step['num']!,
                style: const TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  step['title']!,
                  style: const TextStyle(fontFamily: 'Georgia', color: AppColors.surface, fontSize: 13, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Text(step['desc']!, style: TextStyle(color: AppColors.surface.withValues(alpha: 0.78), fontSize: 11.5, height: 1.4)),
        ],
      ),
    );
  }
}

class _GiveawayFormBody extends GetView<ArtOfBirthController> {
  final bool isMobile;

  const _GiveawayFormBody({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isSubmitted.value) {
        return _RsvpConfirmation(
          participantName: controller.nameController.text.trim(),
          instagramHandle: controller.instagramController.text.trim(),
          onDownloadAgain: controller.downloadPoster,
          onReset: controller.resetRsvp,
        );
      }
      return Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isMobile) ...[
              _RsvpInput(controller: controller.nameController, hint: 'Full Name *', icon: Icons.person_outline),
              const SizedBox(height: 12),
              _RsvpInput(controller: controller.contactController, hint: 'Phone / WhatsApp Number *', icon: Icons.phone_outlined, isPhone: true),
              const SizedBox(height: 12),
              _RsvpInput(
                controller: controller.instagramController,
                hint: 'Instagram Handle (optional)',
                icon: Icons.alternate_email,
                requiredField: false,
              ),
              const SizedBox(height: 12),
              _RsvpInput(
                controller: controller.vehicleController,
                hint: 'Car / Vehicle Model (optional)',
                icon: Icons.directions_car_outlined,
                requiredField: false,
              ),
            ] else ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _RsvpInput(controller: controller.nameController, hint: 'Full Name *', icon: Icons.person_outline),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _RsvpInput(
                      controller: controller.contactController,
                      hint: 'Phone / WhatsApp Number *',
                      icon: Icons.phone_outlined,
                      isPhone: true,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _RsvpInput(
                      controller: controller.instagramController,
                      hint: 'Instagram Handle (optional)',
                      icon: Icons.alternate_email,
                      requiredField: false,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _RsvpInput(
                      controller: controller.vehicleController,
                      hint: 'Car / Vehicle Model (optional)',
                      icon: Icons.directions_car_outlined,
                      requiredField: false,
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 18),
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
                      'I promise to reduce waste, prevent pollution, reuse valuable materials and inspire others to protect our environment.',
                      style: TextStyle(color: AppColors.surface.withValues(alpha: 0.9), fontSize: 13, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
            if (controller.showRulesError.value)
              const Padding(
                padding: EdgeInsets.only(left: 12, top: 4),
                child: Text('Please confirm you have completed the giveaway steps.', style: TextStyle(color: Color(0xFFFFCDD2), fontSize: 12)),
              ),
            if (controller.submitFailed.value)
              const Padding(
                padding: EdgeInsets.only(left: 12, top: 6),
                child: Text(
                  'We couldn’t confirm your entry. Your details are still here. Please try again.',
                  style: TextStyle(color: Color(0xFFFFCDD2), fontSize: 12),
                ),
              ),
            const SizedBox(height: 22),
            SizedBox(
              width: isMobile ? double.infinity : 220,
              child: _AccentSubmitButton(
                label: controller.isSubmitting.value ? 'Submitting...' : 'Submit',
                onTap: controller.isSubmitting.value ? null : controller.submitRsvp,
              ),
            ),
          ],
        ),
      );
    });
  }
}

class _RsvpInput extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData? icon;
  final bool requiredField;
  final bool isPhone;

  const _RsvpInput({required this.controller, required this.hint, this.icon, this.requiredField = true, this.isPhone = false});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
      style: const TextStyle(color: AppColors.surface, fontSize: 14),
      validator: (value) {
        final trimmed = value?.trim() ?? '';
        if (requiredField && trimmed.isEmpty) {
          return 'Required';
        }
        if (isPhone && trimmed.isNotEmpty) {
          final digits = trimmed.replaceAll(RegExp(r'\D'), '');
          if (digits.length < 7) {
            return 'Enter a valid phone number';
          }
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: AppColors.surface.withValues(alpha: 0.55), fontSize: 14),
        prefixIcon: icon != null ? Icon(icon, color: AppColors.surface.withValues(alpha: 0.65), size: 18) : null,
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
  final VoidCallback onDownloadAgain;
  final VoidCallback onReset;

  const _RsvpConfirmation({required this.participantName, required this.instagramHandle, required this.onDownloadAgain, required this.onReset});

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
                  'You\'re entered, $participantName${instagramHandle.isEmpty ? '' : ' ($instagramHandle)'}! '
                  'Winners will be announced on December 31st — start the new year on fresh tyres!',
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
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(3),
              border: Border.all(color: AppColors.accent.withValues(alpha: 0.5)),
            ),
            child: Row(
              children: [
                const Icon(Icons.download_rounded, color: AppColors.accent, size: 18),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Your "Art Of Rebirth" poster is downloading — share it on your WhatsApp Status or Instagram Story and tag @jes.tyrecare.',
                    style: TextStyle(color: AppColors.surface, fontSize: 13, height: 1.4),
                  ),
                ),
                const SizedBox(width: 10),
                TextButton(
                  onPressed: onDownloadAgain,
                  child: const Text(
                    'Download again',
                    style: TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.w700),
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

class EventContactSection extends StatelessWidget {
  const EventContactSection({super.key});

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
                  'ABOUT & CONTACT',
                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 10),
                const Text(
                  'JES Tyre Care — Angamaly & Karukutty',
                  style: TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 28, fontWeight: FontWeight.w400),
                ),
                const SizedBox(height: 12),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: const Text(
                    'Celebrating 12 years of trusted tyre care, wheel alignment, and automotive service in Kerala. '
                    'With ART OF REBIRTH, JES Tyre Care and MAYINARC turn discarded tyres into public art and champion responsible tyre recycling. '
                    'Goodyear supports the project as an official co-sponsor.',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 14, height: 1.65),
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'OUR LOCATIONS & BRANCH DETAILS',
                  style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 16),
                if (isMobile)
                  const Column(
                    children: [
                      _ContactBranchCard(
                        badge: 'MAIN EVENT & BRANCH',
                        name: 'Angamaly (SNDP Junction) Branch',
                        address: 'SNDP Junction, Opposite SNDP Prayer Hall, Angamaly, Kerala 683572',
                        highlight: 'Visit to see the 25-ft ART OF REBIRTH Tyre Christmas Tree & enter the selfie giveaway.',
                        mapUrl: _kSndpMapUrl,
                      ),
                      SizedBox(height: 18),
                      _ContactBranchCard(
                        badge: 'SERVICE & DROP-OFF BRANCH',
                        name: 'Karukutty Branch',
                        address: 'Near Karayamparambu Signal, Karayamparambu, Karukutty, Kerala 683576',
                        highlight: 'Full tyre care, wheel alignment, balancing, and scrap tyre recycling support.',
                        mapUrl: _kKarukuttyMapUrl,
                      ),
                    ],
                  )
                else
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _ContactBranchCard(
                          badge: 'MAIN EVENT & BRANCH',
                          name: 'Angamaly (SNDP Junction) Branch',
                          address: 'SNDP Junction, Opposite SNDP Prayer Hall, Angamaly, Kerala 683572',
                          highlight: 'Visit to see the 25-ft ART OF REBIRTH Tyre Christmas Tree & enter the selfie giveaway.',
                          mapUrl: _kSndpMapUrl,
                        ),
                      ),
                      SizedBox(width: 24),
                      Expanded(
                        child: _ContactBranchCard(
                          badge: 'SERVICE & DROP-OFF BRANCH',
                          name: 'Karukutty Branch',
                          address: 'Near Karayamparambu Signal, Karayamparambu, Karukutty, Kerala 683576',
                          highlight: 'Full tyre care, wheel alignment, balancing, and scrap tyre recycling support.',
                          mapUrl: _kKarukuttyMapUrl,
                        ),
                      ),
                    ],
                  ),
                const SizedBox(height: 28),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(isMobile ? 22 : 30),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: AppColors.accent.withValues(alpha: 0.5)),
                  ),
                  child: Wrap(
                    spacing: 24,
                    runSpacing: 18,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 620),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'OFFICIAL INSTAGRAM',
                              style: TextStyle(color: AppColors.accent, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              '@jes.tyrecare',
                              style: TextStyle(fontFamily: 'Georgia', color: AppColors.surface, fontSize: 24, fontWeight: FontWeight.w400),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Follow @jes.tyrecare for ART OF REBIRTH behind-the-scenes reels, event updates, '
                              'and the December 31st Christmas & New Year Giveaway winner announcement.',
                              style: TextStyle(color: AppColors.surface.withValues(alpha: 0.8), fontSize: 13.5, height: 1.55),
                            ),
                          ],
                        ),
                      ),
                      _AccentSubmitButton(
                        label: 'Follow @jes.tyrecare',
                        onTap: () => openExternalUrl(_kInstagramUrl),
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

class _ContactBranchCard extends StatelessWidget {
  final String badge;
  final String name;
  final String address;
  final String highlight;
  final String mapUrl;

  const _ContactBranchCard({
    required this.badge,
    required this.name,
    required this.address,
    required this.highlight,
    required this.mapUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            badge,
            style: const TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.6),
          ),
          const SizedBox(height: 10),
          Text(
            name,
            style: const TextStyle(fontFamily: 'Georgia', color: AppColors.text, fontSize: 20, fontWeight: FontWeight.w400),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 2),
                child: Icon(Icons.location_on_outlined, color: AppColors.accent, size: 17),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  address,
                  style: const TextStyle(color: AppColors.text, fontSize: 13.5, height: 1.5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            highlight,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 13, height: 1.5),
          ),
          const SizedBox(height: 18),
          _SecondaryActionButton(
            label: 'Open in Google Maps',
            onTap: () => openExternalUrl(mapUrl),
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
    final isMobile = MediaQuery.of(context).size.width < 700;

    return Container(
      width: double.infinity,
      color: AppColors.footerDark,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 48, vertical: 34),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'JES TYRE CARE  ·  OUR BRANCHES',
                  style: TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1.8),
                ),
                const SizedBox(height: 16),
                isMobile
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _BranchTile(
                            name: 'Karukutty Branch',
                            address: 'Near Karayamparambu Signal, Karayamparambu, Karukutty, Kerala 683576',
                            onMapTap: () => openExternalUrl(_kKarukuttyMapUrl),
                          ),
                          const SizedBox(height: 16),
                          _BranchTile(
                            name: 'Angamaly (SNDP Junction) Branch',
                            address: 'SNDP Junction, Opposite SNDP Prayer Hall, Angamaly, Kerala 683572',
                            onMapTap: () => openExternalUrl(_kSndpMapUrl),
                          ),
                        ],
                      )
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: _BranchTile(
                              name: 'Karukutty Branch',
                              address: 'Near Karayamparambu Signal, Karayamparambu, Karukutty, Kerala 683576',
                              onMapTap: () => openExternalUrl(_kKarukuttyMapUrl),
                            ),
                          ),
                          const SizedBox(width: 32),
                          Expanded(
                            child: _BranchTile(
                              name: 'Angamaly (SNDP Junction) Branch',
                              address: 'SNDP Junction, Opposite SNDP Prayer Hall, Angamaly, Kerala 683572',
                              onMapTap: () => openExternalUrl(_kSndpMapUrl),
                            ),
                          ),
                        ],
                      ),
                const SizedBox(height: 22),
                Divider(color: AppColors.surface.withValues(alpha: 0.12), height: 1),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 16,
                  runSpacing: 10,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    Text(
                      'JES Tyre Care × MAYINARC  ·  ART OF REBIRTH',
                      style: TextStyle(color: AppColors.surface.withValues(alpha: 0.65), fontSize: 12),
                    ),
                    _FooterLink(icon: Icons.camera_alt_outlined, label: '@jes.tyrecare', onTap: () => openExternalUrl(_kInstagramUrl)),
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

class _BranchTile extends StatelessWidget {
  final String name;
  final String address;
  final VoidCallback onMapTap;

  const _BranchTile({required this.name, required this.address, required this.onMapTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          name,
          style: const TextStyle(fontFamily: 'Georgia', color: AppColors.surface, fontSize: 16, fontWeight: FontWeight.w400),
        ),
        const SizedBox(height: 6),
        Text(address, style: TextStyle(color: AppColors.surface.withValues(alpha: 0.72), fontSize: 13, height: 1.5)),
        const SizedBox(height: 8),
        _FooterLink(icon: Icons.location_on_outlined, label: 'Open in Google Maps', onTap: onMapTap),
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _FooterLink({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.accent, size: 15),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.accent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProminentGiveawayButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final bool compact;

  const _ProminentGiveawayButton({required this.label, required this.onTap, this.compact = false});

  @override
  State<_ProminentGiveawayButton> createState() => _ProminentGiveawayButtonState();
}

class _ProminentGiveawayButtonState extends State<_ProminentGiveawayButton> {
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
          padding: EdgeInsets.symmetric(horizontal: widget.compact ? 12 : 18, vertical: widget.compact ? 8 : 10),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.primary : AppColors.accent,
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withValues(alpha: _hovered ? 0.35 : 0.25),
                blurRadius: _hovered ? 12 : 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.card_giftcard, color: AppColors.surface, size: widget.compact ? 14 : 16),
              SizedBox(width: widget.compact ? 6 : 8),
              Text(
                widget.label,
                style: TextStyle(color: AppColors.surface, fontSize: widget.compact ? 12 : 13, fontWeight: FontWeight.w700, letterSpacing: 0.5),
              ),
            ],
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

class _SecondaryActionButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _SecondaryActionButton({required this.label, required this.onTap});

  @override
  State<_SecondaryActionButton> createState() => _SecondaryActionButtonState();
}

class _SecondaryActionButtonState extends State<_SecondaryActionButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.primary.withValues(alpha: 0.08) : Colors.transparent,
            borderRadius: BorderRadius.circular(3),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.55)),
          ),
          child: Text(
            widget.label,
            style: const TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 0.4),
          ),
        ),
      ),
    );
  }
}
