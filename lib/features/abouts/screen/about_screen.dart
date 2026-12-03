import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/widget/responsive_font.dart';
import '../../../core/widget/screen_helper.dart';
import '../controller/about_controller.dart';
import '../model/about_model.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AboutController>();

    return Obx(() {
      if (controller.isLoading.value &&
          controller.aboutPages.isEmpty) {
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(60),
            child: CircularProgressIndicator(),
          ),
        );
      }

      if (controller.aboutPages.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.info_outline,
                  size: 45,
                  color: Colors.grey,
                ),
                const SizedBox(height: 12),
                Text(
                  controller.errorMessage.value.isNotEmpty
                      ? controller.errorMessage.value
                      : 'About information is not available.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                ElevatedButton(
                  onPressed: controller.fetchAboutPages,
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        );
      }

      final model = controller.aboutPages.first;

      return _AboutContent(model: model);
    });
  }
}

// ============================================================
// ABOUT CONTENT
// ============================================================

class _AboutContent extends StatelessWidget {
  final AboutPageModel model;

  const _AboutContent({required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8FAFF),
      child: Column(
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              if (ScreenHelper.isDesktop(context) ||
                  ScreenHelper.isTablet(context)) {
                return _DesktopView(model: model);
              }

              return _MobileView(model: model);
            },
          ),

          _StatsSection(model: model),

          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

// ============================================================
// HERO IMAGE
// ============================================================

class _FloatingImage extends StatefulWidget {
  final double height;
  final String? imageUrl;

  const _FloatingImage({
    required this.height,
    this.imageUrl,
  });

  @override
  State<_FloatingImage> createState() => _FloatingImageState();
}

class _FloatingImageState extends State<_FloatingImage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _float;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _float = Tween<double>(
      begin: -8,
      end: 8,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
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
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _float.value),
          child: child,
        );
      },
      child: SizedBox(
        height: widget.height,
        width: double.infinity,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: widget.imageUrl != null &&
              widget.imageUrl!.isNotEmpty
              ? Image.network(
            widget.imageUrl!,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) =>
                _defaultImage(),
          )
              : _defaultImage(),
        ),
      ),
    );
  }

  Widget _defaultImage() {
    return Image.asset(
      'assets/image/shoolboy.jpg',
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => const Center(
        child: Icon(
          Icons.school,
          size: 100,
          color: Colors.blue,
        ),
      ),
    );
  }
}

// ============================================================
// DESKTOP / TABLET VIEW
// ============================================================

class _DesktopView extends StatelessWidget {
  final AboutPageModel model;

  const _DesktopView({required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 80,
        vertical: 70,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: _FloatingImage(
              height: 520,
              imageUrl: model.heroImage,
            ),
          ),
          const SizedBox(width: 70),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  model.heading,
                  style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                    fontSize: RFont.size(
                      context,
                      32,
                      tablet: 42,
                      desktop: 56,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  model.description,
                  style: GoogleFonts.poppins(
                    color: Colors.black54,
                    height: 1.8,
                    fontSize: RFont.size(
                      context,
                      14,
                      tablet: 15,
                      desktop: 17,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                _FeatureList(features: model.features),
                const SizedBox(height: 40),
                _LearnMoreButton(
                  text: model.buttonText,
                  url: model.buttonUrl,
                ),
              ],
            ),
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
  final AboutPageModel model;

  const _MobileView({required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 40,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _FloatingImage(
            height: 250,
            imageUrl: model.heroImage,
          ),
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF3B66F5),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              'About Us',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: RFont.size(context, 12),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            model.heading,
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              height: 1.2,
              fontSize: RFont.size(context, 34),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            model.description,
            style: GoogleFonts.poppins(
              color: Colors.black54,
              height: 1.7,
              fontSize: RFont.size(context, 14),
            ),
          ),
          const SizedBox(height: 30),
          _FeatureList(features: model.features),
          const SizedBox(height: 35),
          _LearnMoreButton(
            text: model.buttonText,
            url: model.buttonUrl,
          ),
        ],
      ),
    );
  }
}

// ============================================================
// FEATURE LIST
// ============================================================

class _FeatureList extends StatelessWidget {
  final List<AboutFeatureModel> features;

  const _FeatureList({required this.features});

  @override
  Widget build(BuildContext context) {
    if (features.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: features.map((feature) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: Row(
            children: [
              const Icon(
                Icons.check_circle,
                color: Color(0xFF3B66F5),
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  feature.title,
                  style: GoogleFonts.poppins(
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                    fontSize: RFont.size(
                      context,
                      14,
                      tablet: 15,
                      desktop: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

// ============================================================
// LEARN MORE BUTTON
// ============================================================

class _LearnMoreButton extends StatelessWidget {
  final String text;
  final String? url;

  const _LearnMoreButton({
    required this.text,
    this.url,
  });

  Future<void> _openUrl() async {
    final value = url?.trim() ?? '';

    if (value.isEmpty) return;

    final uri = Uri.tryParse(value);

    if (uri == null ||
        !uri.hasAuthority ||
        !['http', 'https'].contains(uri.scheme)) {
      return;
    }

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ScreenHelper.isDesktop(context)
          ? null
          : double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF3B66F5),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: 26,
            vertical: 20,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: _openUrl,
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

// ============================================================
// STATS SECTION
// ============================================================

class _StatsSection extends StatelessWidget {
  final AboutPageModel model;

  const _StatsSection({required this.model});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ScreenHelper.isDesktop(context);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 40,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
      ),
      child: Column(
        children: [
          Text(
            model.statsHeading,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontSize: RFont.size(
                context,
                22,
                tablet: 28,
                desktop: 34,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            model.statsSubheading,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.black54,
              height: 1.7,
              fontSize: RFont.size(
                context,
                13,
                tablet: 14,
                desktop: 16,
              ),
            ),
          ),
          const SizedBox(height: 40),
          if (model.stats.isNotEmpty)
            LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = isDesktop
                    ? 4
                    : constraints.maxWidth < 500
                    ? 2
                    : 3;

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: model.stats.length,
                  gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.2,
                  ),
                  itemBuilder: (context, index) {
                    final stat = model.stats[index];

                    return _AnimatedInfoCard(
                      value: stat.value,
                      title: stat.title,
                      icon: _getStatIcon(stat.iconName),
                    );
                  },
                );
              },
            ),
        ],
      ),
    );
  }

  IconData _getStatIcon(String name) {
    switch (name.toLowerCase().trim()) {
      case 'users':
      case 'groups':
      case 'students':
        return Icons.groups_rounded;

      case 'book':
      case 'books':
      case 'menu_book':
        return Icons.menu_book_rounded;

      case 'trophy':
      case 'award':
      case 'success':
        return Icons.emoji_events_rounded;

      case 'support':
      case 'support_agent':
        return Icons.support_agent_rounded;

      case 'clock':
      case 'time':
        return Icons.access_time_rounded;

      case 'school':
        return Icons.school_rounded;

      default:
        return Icons.analytics_rounded;
    }
  }
}

// ============================================================
// ANIMATED INFO CARD
// ============================================================

class _AnimatedInfoCard extends StatefulWidget {
  final String value;
  final String title;
  final IconData icon;

  const _AnimatedInfoCard({
    required this.value,
    required this.title,
    required this.icon,
  });

  @override
  State<_AnimatedInfoCard> createState() =>
      _AnimatedInfoCardState();
}

class _AnimatedInfoCardState extends State<_AnimatedInfoCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.basic,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
        transform: Matrix4.identity()
          ..translate(0.0, _hovering ? -8.0 : 0.0)
          ..scale(_hovering ? 1.025 : 1.0),
        transformAlignment: Alignment.center,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: _hovering
                ? const Color(0xFF3B66F5).withOpacity(0.5)
                : Colors.black12,
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                _hovering ? 0.09 : 0.02,
              ),
              blurRadius: _hovering ? 25 : 10,
              offset: Offset(0, _hovering ? 12 : 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF3B66F5).withOpacity(
                  _hovering ? 0.18 : 0.1,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: AnimatedRotation(
                turns: _hovering ? 0.08 : 0,
                duration: const Duration(milliseconds: 350),
                child: Icon(
                  widget.icon,
                  color: const Color(0xFF3B66F5),
                  size: 28,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              widget.value,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                color: Colors.black,
                fontSize: RFont.size(
                  context,
                  16,
                  tablet: 16,
                  desktop: 18,
                ),
              ),
            ),
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: Colors.black54,
                fontWeight: FontWeight.w500,
                fontSize: RFont.size(
                  context,
                  12,
                  tablet: 14,
                  desktop: 14,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}