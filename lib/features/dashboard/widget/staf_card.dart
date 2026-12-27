import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/utils/app_color.dart';
import '../controller/staff_controller.dart';
import '../model/staff_model.dart';

class StafCard extends StatefulWidget {
  const StafCard({super.key});

  @override
  State<StafCard> createState() => _StafCardState();
}

class _StafCardState extends State<StafCard> {
  static const List<Color> _tints = [
    AppColor.softBackground,
    AppColor.surfaceTint,
    AppColor.softBackground,
    AppColor.surfaceTint,
  ];

  static const List<Color> _accents = [
    AppColor.primary,
    AppColor.primaryDark,
    AppColor.electricIndigo,
    AppColor.accentBright,
  ];

  StaffController _resolveController() {
    if (Get.isRegistered<StaffController>()) {
      return Get.find<StaffController>();
    }
    return Get.put(StaffController());
  }

  Future<void> _openUrl(BuildContext context, String rawUrl) async {
    final uri = Uri.tryParse(rawUrl.trim());
    if (uri == null) return;

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Could not open link')));
      }
    }
  }

  String _whatsappUrl(String rawNumber) {
    final digits = rawNumber.replaceAll(RegExp(r'[^0-9]'), '');
    return 'https://wa.me/$digits';
  }

  @override
  Widget build(BuildContext context) {
    final controller = _resolveController();

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isMobile = width < 600;
        final side = isMobile ? 12.0 : 40.0;
        final gap = isMobile ? 8.0 : 16.0;
        final availableWidth = width - side * 2;

        // ── Container-wise card sizing (no per-breakpoint statics) ────────
        const double minCardWidth = 200.0;
        const double minCardsPerView = 1.8;
        const double cardAspectRatio = 0.74; // width / height

        final double cardWidth =
        availableWidth >= minCardWidth * minCardsPerView
            ? minCardWidth
            : availableWidth / minCardsPerView;
        final double itemHeight = cardWidth / cardAspectRatio;
        // ──────────────────────────────────────────────────────────────────

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: side, vertical: 20),
          child: Obx(() {
            if (controller.isLoading.value && controller.staffList.isEmpty) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(child: CircularProgressIndicator()),
              );
            }

            if (controller.errorMessage.value.isNotEmpty &&
                controller.staffList.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Text(
                    controller.errorMessage.value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppColor.textIndigo),
                  ),
                ),
              );
            }

            final members = controller.staffList
                .where((staff) => staff.isActive)
                .toList();

            return Column(
              children: [
                Text(
                  'Our Team',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColor.primaryDarker,
                    fontSize: isMobile ? 24 : 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: const Text(
                    'Meet the mentors, educators, and specialists guiding every cohort.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColor.textIndigo,
                      fontSize: 16,
                      height: 1.45,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                if (members.isEmpty)
                  const SizedBox.shrink()
                else
                  _buildHorizontalListView(
                    members: members,
                    cardWidth: cardWidth,
                    gap: gap,
                    itemHeight: itemHeight,
                  ),
              ],
            );
          }),
        );
      },
    );
  }

  /// Horizontal scrolling row using [SingleChildScrollView].
  /// [scrollDirection: Axis.horizontal] is required — otherwise it scrolls
  /// vertically inside a bounded height and overflows.
  Widget _buildHorizontalListView({
    required List<StaffProfile> members,
    required double cardWidth,
    required double gap,
    required double itemHeight,
  }) {
    return SizedBox(
      height: itemHeight,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: List.generate(members.length, (index) {
            final isLast = index == members.length - 1;
            return Padding(
              padding: EdgeInsets.only(right: isLast ? 0 : gap),
              child: SizedBox(
                width: cardWidth,
                child: _StaffTile(
                  staff: members[index],
                  cardTint: _tints[index % _tints.length],
                  accentColor: _accents[index % _accents.length],
                  onOpenUrl: (url) => _openUrl(context, url),
                  onOpenWhatsApp: (number) =>
                      _openUrl(context, _whatsappUrl(number)),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _StaffTile extends StatelessWidget {
  final StaffProfile staff;
  final Color cardTint;
  final Color accentColor;
  final ValueChanged<String> onOpenUrl;
  final ValueChanged<String> onOpenWhatsApp;

  const _StaffTile({
    required this.staff,
    required this.cardTint,
    required this.accentColor,
    required this.onOpenUrl,
    required this.onOpenWhatsApp,
  });

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }

  bool _hasValue(String? value) => value != null && value.trim().isNotEmpty;

  Widget _initialsPlaceholder({required double fontSize}) {
    final text = _initials(staff.name);
    return Container(
      color: Colors.white,
      alignment: Alignment.center,
      child: Text(
        text.isEmpty ? '?' : text,
        style: TextStyle(
          color: accentColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  /// Full-width banner avatar used at the top of every card.
  Widget _buildBannerAvatar() {
    final hasImage = _hasValue(staff.image);
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final minDim = constraints.maxHeight < constraints.maxWidth
              ? constraints.maxHeight
              : constraints.maxWidth;
          final fontSize = minDim * 0.32;

          return hasImage
              ? Image.network(
            staff.image!.trim(),
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                _initialsPlaceholder(fontSize: fontSize),
          )
              : _initialsPlaceholder(fontSize: fontSize);
        },
      ),
    );
  }

  List<Widget> _buildSocialButtons() {
    return [
      if (_hasValue(staff.linkedinUrl))
        _SocialButton(
          tooltip: 'LinkedIn',
          icon: Icons.work_outline,
          accentColor: accentColor,
          onPressed: () => onOpenUrl(staff.linkedinUrl!),
        ),
      if (_hasValue(staff.instagramUrl))
        _SocialButton(
          tooltip: 'Instagram',
          icon: Icons.camera_alt_outlined,
          accentColor: accentColor,
          onPressed: () => onOpenUrl(staff.instagramUrl!),
        ),
      if (_hasValue(staff.facebookUrl))
        _SocialButton(
          tooltip: 'Facebook',
          icon: Icons.public,
          accentColor: accentColor,
          onPressed: () => onOpenUrl(staff.facebookUrl!),
        ),
      if (_hasValue(staff.websiteUrl))
        _SocialButton(
          tooltip: 'Website',
          icon: Icons.language,
          accentColor: accentColor,
          onPressed: () => onOpenUrl(staff.websiteUrl!),
        ),
      if (_hasValue(staff.whatsappNumber))
        _SocialButton(
          tooltip: 'WhatsApp',
          icon: Icons.chat_outlined,
          accentColor: accentColor,
          onPressed: () => onOpenWhatsApp(staff.whatsappNumber!),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final socials = _buildSocialButtons();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColor.borderSubtle),
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Banner avatar fills the top; 60px reserved at bottom for overlap.
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildBannerAvatar()),
              const SizedBox(height: 60),
            ],
          ),

          // Bottom-left content: rounded role tab, name, socials.
          Positioned(
            bottom: 0,
            left: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(top: 10, right: 14),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(50),
                    ),
                  ),
                  child: Text(
                    staff.role,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.start,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColor.textIndigo,
                      fontSize: 10,
                      height: 1.25,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  staff.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColor.primaryDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (socials.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 2,
                    runSpacing: 0,
                    children: socials,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String tooltip;
  final IconData icon;
  final Color accentColor;
  final VoidCallback onPressed;

  const _SocialButton({
    required this.tooltip,
    required this.icon,
    required this.accentColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(8),
      child: Tooltip(
        message: tooltip,
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Icon(icon, size: 16, color: accentColor),
        ),
      ),
    );
  }
}