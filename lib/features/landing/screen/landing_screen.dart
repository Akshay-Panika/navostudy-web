import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/widget/responsive_font.dart';
import '../../../core/widget/screen_helper.dart';
import '../../enquiry/widget/enquiry_form_card.dart';
import '../../landing/controller/landing_controller.dart';
import '../../landing/model/landing_hero_model.dart';

// ============================================================
// HELPERS — icon & color resolvers
// ============================================================

IconData iconFromLucide(String name) {
  final n = name.toLowerCase().replaceAll('_', '-').trim();
  switch (n) {
    case 'calendar':
      return Icons.calendar_today_outlined;
    case 'graduation-cap':
      return Icons.school_outlined;
    case 'assignment':
      return Icons.assignment_outlined;
    case 'smart-toy':
    case 'bot':
      return Icons.smart_toy_outlined;
    case 'hearing':
      return Icons.hearing;
    case 'mic':
      return Icons.mic_none;
    case 'edit':
      return Icons.edit_outlined;
    case 'menu-book':
    case 'book':
      return Icons.menu_book_outlined;
    case 'analytics':
    case 'bar-chart':
      return Icons.analytics_outlined;
    case 'home':
      return Icons.home_outlined;
    case 'user':
      return Icons.person_outline;
    case 'star':
      return Icons.star_outline;
    case 'clock':
      return Icons.access_time;
    case 'check':
      return Icons.check_circle_outline;
    case 'award':
      return Icons.workspace_premium_outlined;
    case 'target':
      return Icons.gps_fixed;
    case 'headphones':
      return Icons.headphones_outlined;
    case 'pen':
      return Icons.edit_note;
    case 'file-text':
      return Icons.description_outlined;
    case 'zap':
      return Icons.bolt_outlined;
    case 'trending-up':
      return Icons.trending_up;
    case 'play':
      return Icons.play_circle_outline;
    default:
      return Icons.star_outline;
  }
}

Color colorFromHex(String hex, {Color fallback = const Color(0xFFEEF0FF)}) {
  try {
    var h = hex.replaceAll('#', '').trim();
    if (h.length == 6) h = 'FF$h';
    return Color(int.parse(h, radix: 16));
  } catch (_) {
    return fallback;
  }
}

// ============================================================
// LANDING SCREEN
// ============================================================

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  bool _showEnrollForm = false;
  final controller = Get.find<LandingController>();

  void _toggleEnrollForm() {
    setState(() => _showEnrollForm = !_showEnrollForm);
  }

  /// Current landing config (or defaults if empty)
  LandingHeroModel get _data {
    if (controller.landingPages.isNotEmpty) {
      return controller.landingPages.first;
    }
    return LandingHeroModel(
      trustBadgeText: "Trusted by 10k+ test-takers",
      showTrustBadge: true,
      heading: "Reach Your Target",
      highlightedHeading: "Navo Study",
      buttonText: "Enroll Now",
      ratingText: "Top Rated Navo Study Resource 2026",
      showRating: true,
      isActive: true,
      features:  [
        HeroFeatureModel(title: "50 mock exams", iconName: "calendar"),
        HeroFeatureModel(title: "Guide & Tips", iconName: "graduation-cap"),
        HeroFeatureModel(title: "3,000+ sample tests", iconName: "assignment"),
        HeroFeatureModel(title: "AI-powered scoring", iconName: "smart-toy"),
      ],
      skillCards:  [
        HeroSkillCardModel(
            title: "Listening",
            iconName: "hearing",
            iconBackgroundColor: "#ECEFFB",
            iconColor: "#000000"),
        HeroSkillCardModel(
            title: "Speaking",
            iconName: "mic",
            iconBackgroundColor: "#FDF2EB",
            iconColor: "#000000"),
        HeroSkillCardModel(
            title: "Writing",
            iconName: "edit",
            iconBackgroundColor: "#E6F7F4",
            iconColor: "#000000"),
        HeroSkillCardModel(
            title: "Reading",
            iconName: "menu-book",
            iconBackgroundColor: "#FCEEF3",
            iconColor: "#000000"),
        HeroSkillCardModel(
            title: "Mock Exams",
            iconName: "analytics",
            iconBackgroundColor: "#F3EBF9",
            iconColor: "#000000"),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // Optional: show a spinner only on cold start
      if (controller.isLoading.value && controller.landingPages.isEmpty) {
        return const Center(child: CircularProgressIndicator());
      }

      final data = _data;

      return LayoutBuilder(
        builder: (context, constraints) {
          if (ScreenHelper.isDesktop(context)) {
            return _DesktopView(
              data: data,
              showEnrollForm: _showEnrollForm,
              onToggleEnrollForm: _toggleEnrollForm,
            );
          }

          if (ScreenHelper.isTablet(context)) {
            return _TabletView(
              data: data,
              showEnrollForm: _showEnrollForm,
              onToggleEnrollForm: _toggleEnrollForm,
            );
          }

          return _MobileView(
            data: data,
            showEnrollForm: _showEnrollForm,
            onToggleEnrollForm: _toggleEnrollForm,
          );
        },
      );
    });
  }
}

// ============================================================
// HOVER SCALE ANIMATION
// ============================================================

class HoverScale extends StatefulWidget {
  final Widget child;
  final double scale;

  const HoverScale({super.key, required this.child, this.scale = 1.05});

  @override
  State<HoverScale> createState() => _HoverScaleState();
}

class _HoverScaleState extends State<HoverScale> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedScale(
        scale: _hovering ? widget.scale : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

// ============================================================
// DESKTOP VIEW
// ============================================================

class _DesktopView extends StatelessWidget {
  final LandingHeroModel data;
  final bool showEnrollForm;
  final VoidCallback onToggleEnrollForm;

  const _DesktopView({
    required this.data,
    required this.showEnrollForm,
    required this.onToggleEnrollForm,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 80),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 6,
                child: LandingContent(
                  data: data,
                  isCenter: false,
                  showEnrollForm: showEnrollForm,
                  onToggleEnrollForm: onToggleEnrollForm,
                ),
              ),
              const SizedBox(width: 50),
              Expanded(
                flex: 5,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: data.features
                            .map((f) => Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: FeatureItem(
                            icon: iconFromLucide(f.iconName),
                            title: f.title,
                          ),
                        ))
                            .toList(),
                      ),
                    ),
                    Expanded(child: HeroImage(data: data)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 80),
          Row(
            children: data.skillCards.map((card) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: BottomTabCard(
                    icon: iconFromLucide(card.iconName),
                    title: card.title,
                    color: colorFromHex(card.iconBackgroundColor),
                    iconColor: colorFromHex(card.iconColor,
                        fallback: Colors.black),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// TABLET VIEW
// ============================================================

class _TabletView extends StatelessWidget {
  final LandingHeroModel data;
  final bool showEnrollForm;
  final VoidCallback onToggleEnrollForm;

  const _TabletView({
    required this.data,
    required this.showEnrollForm,
    required this.onToggleEnrollForm,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 50),
      child: Column(
        children: [
          LandingContent(
            data: data,
            isCenter: true,
            showEnrollForm: showEnrollForm,
            onToggleEnrollForm: onToggleEnrollForm,
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: data.features
                      .map((f) => Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: FeatureItem(
                      icon: iconFromLucide(f.iconName),
                      title: f.title,
                    ),
                  ))
                      .toList(),
                ),
              ),
              Expanded(child: HeroImage(data: data)),
            ],
          ),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            itemCount: data.skillCards.length,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              childAspectRatio: 1.4,
            ),
            itemBuilder: (context, index) {
              final card = data.skillCards[index];
              return BottomTabCard(
                icon: iconFromLucide(card.iconName),
                title: card.title,
                color: colorFromHex(card.iconBackgroundColor),
                iconColor:
                colorFromHex(card.iconColor, fallback: Colors.black),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ============================================================
// MOBILE VIEW
// ============================================================

class _MobileView extends StatelessWidget {
  final LandingHeroModel data;
  final bool showEnrollForm;
  final VoidCallback onToggleEnrollForm;

  const _MobileView({
    required this.data,
    required this.showEnrollForm,
    required this.onToggleEnrollForm,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          LandingContent(
            data: data,
            isCenter: true,
            showEnrollForm: showEnrollForm,
            onToggleEnrollForm: onToggleEnrollForm,
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: data.features
                      .map((f) => Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: FeatureItem(
                      icon: iconFromLucide(f.iconName),
                      title: f.title,
                    ),
                  ))
                      .toList(),
                ),
              ),
              Expanded(child: HeroImage(data: data)),
            ],
          ),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            itemCount: data.skillCards.length,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              childAspectRatio: 1.1,
            ),
            itemBuilder: (context, index) {
              final card = data.skillCards[index];
              return BottomTabCard(
                icon: iconFromLucide(card.iconName),
                title: card.title,
                color: colorFromHex(card.iconBackgroundColor),
                iconColor:
                colorFromHex(card.iconColor, fallback: Colors.black),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ============================================================
// LANDING CONTENT
// ============================================================

class LandingContent extends StatelessWidget {
  final LandingHeroModel data;
  final bool isCenter;
  final bool showEnrollForm;
  final VoidCallback onToggleEnrollForm;

  const LandingContent({
    super.key,
    required this.data,
    required this.isCenter,
    required this.showEnrollForm,
    required this.onToggleEnrollForm,
  });

  @override
  Widget build(BuildContext context) {
    final heading = data.heading.isEmpty ? "Reach Your Target" : data.heading;
    final highlighted = data.highlightedHeading.isEmpty
        ? "Navo Study"
        : data.highlightedHeading;
    final buttonText =
    data.buttonText.isEmpty ? "Enroll Now" : data.buttonText;

    return Column(
      crossAxisAlignment:
      isCenter ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        // ---- Trust badge ----
        if (data.showTrustBadge && data.trustBadgeText.isNotEmpty)
          _buildBadge(context),

        const SizedBox(height: 25),

        // ---- Heading ----
        RichText(
          textAlign: isCenter ? TextAlign.center : TextAlign.start,
          text: TextSpan(
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: RFont.size(context, 34, tablet: 42, desktop: 58),
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
            children: [
              TextSpan(text: "$heading\n"),
              TextSpan(
                text: highlighted,
                style: const TextStyle(color: Color(0xFF3B66F5)),
              ),
            ],
          ),
        ),

        const SizedBox(height: 30),

        // ---- Enroll button ----
        HoverScale(
          scale: 1.06,
          child: ElevatedButton.icon(
            onPressed: onToggleEnrollForm,
            icon: const Icon(Icons.add, color: Colors.white),
            label: Text(buttonText),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3B66F5),
              foregroundColor: Colors.white,
              elevation: 0,
              shadowColor: const Color(0xFF3B66F5).withOpacity(0.5),
              padding:
              const EdgeInsets.symmetric(horizontal: 26, vertical: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        ),

        // ---- Enroll form ----
        AnimatedCrossFade(
          firstChild: const SizedBox(height: 0, width: double.infinity),
          secondChild: const Padding(
            padding: EdgeInsets.only(top: 24),
            child: EnquiryFormCard(),
          ),
          crossFadeState: showEnrollForm
              ? CrossFadeState.showSecond
              : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 400),
          sizeCurve: Curves.easeInOut,
        ),

        const SizedBox(height: 24),

        // ---- Rating ----
        if (data.showRating &&
            data.ratingText != null &&
            data.ratingText!.isNotEmpty)
          Row(
            mainAxisAlignment: isCenter
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              const Icon(
                Icons.workspace_premium,
                color: Colors.orange,
                size: 18,
              ),
              const SizedBox(width: 6),
              Text(
                data.ratingText!,
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                  fontSize:
                  RFont.size(context, 12, tablet: 14, desktop: 13),
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildBadge(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF07E3F),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: List.generate(
              3,
                  (index) => Container(
                margin: const EdgeInsets.only(right: 4),
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white24,
                ),
                child: const Icon(
                  Icons.person,
                  size: 14,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            data.trustBadgeText,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: RFont.size(context, 12, tablet: 14, desktop: 14),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// FEATURE ITEM - HOVER ANIMATION
// ============================================================

class FeatureItem extends StatefulWidget {
  final IconData icon;
  final String title;

  const FeatureItem({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  State<FeatureItem> createState() => _FeatureItemState();
}

class _FeatureItemState extends State<FeatureItem> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.basic,
      child: AnimatedSlide(
        offset: _hovering ? const Offset(0.03, 0) : Offset.zero,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: _hovering ? 1.18 : 1.0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              child: Icon(
                widget.icon,
                size: 22,
                color:
                _hovering ? const Color(0xFF3B66F5) : Colors.black87,
              ),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                widget.title,
                style: TextStyle(
                  color:
                  _hovering ? const Color(0xFF3B66F5) : Colors.black87,
                  fontWeight: FontWeight.w600,
                  fontSize:
                  RFont.size(context, 14, tablet: 16, desktop: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// HERO IMAGE - FLOATING ANIMATION
// ============================================================

class HeroImage extends StatefulWidget {
  final LandingHeroModel data;
  const HeroImage({super.key, required this.data});

  @override
  State<HeroImage> createState() => _HeroImageState();
}

class _HeroImageState extends State<HeroImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _float;

  ImageProvider get _imageProvider {
    final url = widget.data.heroImage;
    if (url != null && url.isNotEmpty) {
      return NetworkImage(url);
    }
    return const AssetImage('assets/image/shoolboy.jpg');
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _float = Tween<double>(begin: -8, end: 8).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _float,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, _float.value),
        child: child,
      ),
      child: Container(
        height: ScreenHelper.isMobile(context) ? 300 : 350,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.contain,
            image: _imageProvider,
            onError: (_, __) {
              // Fallback to asset if network image fails
            },
          ),
        ),
      ),
    );
  }
}

// ============================================================
// BOTTOM TAB CARD - HOVER ANIMATION
// ============================================================

class BottomTabCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final Color color;
  final Color iconColor;

  const BottomTabCard({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
    this.iconColor = Colors.black,
  });

  @override
  State<BottomTabCard> createState() => _BottomTabCardState();
}

class _BottomTabCardState extends State<BottomTabCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedSlide(
        offset: _hovering ? const Offset(0, -0.05) : Offset.zero,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color:
              _hovering ? widget.color.withOpacity(0.7) : Colors.grey,
              width: _hovering ? 1.2 : 0.3,
            ),
            boxShadow: [
              BoxShadow(
                color: _hovering
                    ? widget.color.withOpacity(0.3)
                    : Colors.black.withOpacity(0.03),
                blurRadius: _hovering ? 20 : 12,
                offset: Offset(0, _hovering ? 12 : 4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: widget.color,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  widget.icon,
                  color: widget.iconColor,
                  size: RFont.size(context, 14, tablet: 16, desktop: 20),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: RFont.size(context, 10, tablet: 14, desktop: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}