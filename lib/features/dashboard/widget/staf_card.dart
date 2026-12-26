import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/utils/app_color.dart';
import '../controller/staff_controller.dart';
import '../model/staff_model.dart';

class StafCard extends StatelessWidget {
  const StafCard({super.key});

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
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open link')),
        );
      }
    }
  }

  String _whatsappUrl(String rawNumber) {
    final digits = rawNumber.replaceAll(RegExp(r'[^0-9]'), '');
    return 'https://wa.me/$digits';
  }

  int _responsiveCrossAxisCount(double width, int itemCount) {
    if (itemCount <= 1) return 1;
    final maxCols = width < 600 ? 3 : (width < 1100 ? 2 : 4);
    return itemCount < maxCols ? itemCount : maxCols;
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

            final crossAxisCount =
            _responsiveCrossAxisCount(width, members.length);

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
                      fontSize: 15,
                      height: 1.45,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                if (members.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 28,
                    ),
                    decoration: BoxDecoration(
                      color: AppColor.softBackground,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColor.borderSubtle),
                    ),
                    child: const Text(
                      'No staff profiles available.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColor.textIndigo, fontSize: 15),
                    ),
                  )
                else
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: members.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: gap,
                      mainAxisSpacing: gap,
                      mainAxisExtent: isMobile ? 196 : 132,
                    ),
                    itemBuilder: (context, index) => _StaffTile(
                      staff: members[index],
                      cardTint: _tints[index % _tints.length],
                      accentColor: _accents[index % _accents.length],
                      compact: isMobile,
                      onOpenUrl: (url) => _openUrl(context, url),
                      onOpenWhatsApp: (number) =>
                          _openUrl(context, _whatsappUrl(number)),
                    ),
                  ),
              ],
            );
          }),
        );
      },
    );
  }
}

class _StaffTile extends StatelessWidget {
  final StaffProfile staff;
  final Color cardTint;
  final Color accentColor;
  final bool compact;
  final ValueChanged<String> onOpenUrl;
  final ValueChanged<String> onOpenWhatsApp;

  const _StaffTile({
    required this.staff,
    required this.cardTint,
    required this.accentColor,
    required this.compact,
    required this.onOpenUrl,
    required this.onOpenWhatsApp,
  });

  String _initials(String name) {
    final parts =
    name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }

  bool _hasValue(String? value) => value != null && value.trim().isNotEmpty;

  Widget _buildAvatar({required double radius, required double size}) {
    final hasImage = _hasValue(staff.image);

    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.white,
      child: ClipOval(
        child: hasImage
            ? Image.network(
          staff.image!.trim(),
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _InitialsAvatar(
            initials: _initials(staff.name),
            accentColor: accentColor,
            size: size,
          ),
        )
            : _InitialsAvatar(
          initials: _initials(staff.name),
          accentColor: accentColor,
          size: size,
        ),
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
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 16,
        vertical: compact ? 12 : 20,
      ),
      decoration: BoxDecoration(
        color: cardTint,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColor.borderSubtle),
      ),
      child: compact
          ? Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildAvatar(radius: 36, size: 65),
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
          const SizedBox(height: 2),
          Text(
            staff.role,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColor.textIndigo,
              fontSize: 10,
              height: 1.25,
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
      )
          : Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildAvatar(radius: 50, size: 80),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  staff.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColor.primaryDark,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  staff.role,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColor.textIndigo,
                    fontSize: 14,
                    height: 1.35,
                  ),
                ),
                if (socials.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 4,
                    runSpacing: 2,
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

class _InitialsAvatar extends StatelessWidget {
  final String initials;
  final Color accentColor;
  final double size;

  const _InitialsAvatar({
    required this.initials,
    required this.accentColor,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      color: Colors.white,
      alignment: Alignment.center,
      child: Text(
        initials.isEmpty ? '?' : initials,
        style: TextStyle(
          color: accentColor,
          fontSize: size * 0.32,
          fontWeight: FontWeight.w800,
        ),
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
