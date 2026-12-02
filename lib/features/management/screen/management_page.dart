
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/widget/responsive_font.dart';
import '../../../core/widget/screen_helper.dart';
import '../controller/staff_profile_controller.dart';
import '../model/staff_profile_model.dart';

class ManagementPage extends StatelessWidget {
  const ManagementPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<StaffProfileController>();

    return SingleChildScrollView(
      child: Column(
        spacing: 30,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              vertical: 16,
              horizontal: ScreenHelper.isMobile(context) ? 12 : 50,
            ),
            child: Row(
              spacing: 12,
              children: [
                Expanded(
                  child: Container(height: 2, color: Colors.blue),
                ),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Navo',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const TextSpan(
                        text: 'Study',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const TextSpan(
                        text: ' Team',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(height: 2, color: Colors.blue),
                ),
              ],
            ),
          ),

          // STAFF API DATA
          Obx(() {
            if (controller.isLoading.value &&
                controller.staffList.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(40),
                child: CircularProgressIndicator(),
              );
            }

            if (controller.staffList.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(40),
                child: Text(
                  'No staff members available',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              );
            }

            final staff = controller.staffList;

            return Wrap(
              spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: List.generate(staff.length, (index) {
                return AnimatedTeamCard(
                  member: staff[index],
                );
              }),
            );
          }),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// STAFF CARD
class AnimatedTeamCard extends StatefulWidget {
  final StaffProfileModel member;

  const AnimatedTeamCard({
    super.key,
    required this.member,
  });

  @override
  State<AnimatedTeamCard> createState() =>
      _AnimatedTeamCardState();
}

class _AnimatedTeamCardState extends State<AnimatedTeamCard> {
  bool isHovered = false;
  bool isTapped = false;

  Future<void> openUrl(String? url) async {
    if (url == null || url.trim().isEmpty) return;

    final uri = Uri.tryParse(url);

    if (uri == null || !uri.hasScheme) return;

    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    final member = widget.member;

    double scale = isHovered ? 1.03 : 1.0;

    if (isTapped) scale = 0.97;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => isTapped = true),
        onTapUp: (_) => setState(() => isTapped = false),
        onTapCancel: () => setState(() => isTapped = false),
        child: AnimatedScale(
          scale: scale,
          duration: const Duration(milliseconds: 200),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: ScreenHelper.isMobile(context) ? 320 : 380,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isHovered
                    ? Colors.blue
                    : Colors.blue.withOpacity(0.15),
                width: isHovered ? 1 : 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(
                    isHovered ? 0.2 : 0.08,
                  ),
                  blurRadius: isHovered ? 30 : 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    // PROFILE IMAGE
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(0.2),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: ScreenHelper.isMobile(context)
                                ? 40
                                : 50,
                            backgroundColor: Colors.blue.shade50,
                            backgroundImage:
                            member.image != null &&
                                member.image!.isNotEmpty
                                ? NetworkImage(member.image!)
                                : null,
                            child: member.image == null ||
                                member.image!.isEmpty
                                ? const Icon(
                              Icons.person,
                              size: 45,
                              color: Colors.blue,
                            )
                                : null,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(5),
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.verified,
                            size: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(width: 16),

                    // STAFF DETAILS
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            member.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: RFont.size(
                                context,
                                16,
                                tablet: 18,
                                desktop: 20,
                              ),
                              fontWeight: FontWeight.w800,
                              color: Colors.black87,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              member.role,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: RFont.size(
                                  context,
                                  10,
                                  tablet: 12,
                                  desktop: 13,
                                ),
                                fontWeight: FontWeight.w600,
                                color: Colors.blue.shade700,
                              ),
                            ),
                          ),


                        ],
                      ),
                    ),
                  ],
                ),


                const SizedBox(height: 12),
                // VIEW PROFILE
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    // SOCIAL LINKS
                    Row(
                      spacing: 10,
                      children: [
                        _buildSocialIcon(
                          FontAwesomeIcons.instagram,
                          member.instagramUrl,
                        ),
                        _buildSocialIcon(
                          FontAwesomeIcons.facebook,
                          member.facebookUrl,
                        ),
                        _buildSocialIcon(
                          FontAwesomeIcons.linkedin,
                          member.linkedinUrl,
                        ),
                        _buildSocialIcon(
                          FontAwesomeIcons.globe,
                          member.websiteUrl,
                        ),
                      ],
                    ),

                    InkWell(
                      onTap: () {
                        if (member.instagramUrl != null &&
                            member.instagramUrl!.isNotEmpty) {
                          openUrl(member.instagramUrl);
                        } else if (member.websiteUrl != null) {
                          openUrl(member.websiteUrl);
                        } else if (member.linkedinUrl != null) {
                          openUrl(member.linkedinUrl);
                        } else if (member.facebookUrl != null) {
                          openUrl(member.facebookUrl);
                        }
                      },
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: Colors.blue,
                            width: 1.2,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.link,
                              size: 14,
                              color: Colors.blue,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              "View Profile",
                              style: TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w600,
                                fontSize: RFont.size(
                                  context,
                                  11,
                                  tablet: 12,
                                  desktop: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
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

  Widget _buildSocialIcon(
      FaIconData icon,
      String? url,
      ) {
    final hasUrl = url != null && url.trim().isNotEmpty;

    return InkWell(
      onTap: hasUrl ? () => openUrl(url) : null,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          shape: BoxShape.circle,
        ),
        child: FaIcon(
          icon,
          size: 14,
          color: hasUrl ? Colors.blue : Colors.grey.shade400,
        ),
      ),
    );
  }
}
