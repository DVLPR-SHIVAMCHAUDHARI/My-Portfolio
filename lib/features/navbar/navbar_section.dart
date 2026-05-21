import 'package:flutter/material.dart';

import '../../core/responsive/responsive.dart';
import 'package:url_launcher/url_launcher.dart';

class NavbarSection extends StatelessWidget {
  final VoidCallback onHomeTap;
  final VoidCallback onProjectsTap;
  final VoidCallback onExperienceTap;
  final VoidCallback onSkillsTap;
  final VoidCallback onAboutTap;
  final VoidCallback onContactTap;

  const NavbarSection({
    super.key,
    required this.onHomeTap,
    required this.onProjectsTap,
    required this.onExperienceTap,
    required this.onSkillsTap,
    required this.onAboutTap,
    required this.onContactTap,
  });
  Future<void> downloadResume() async {
    final Uri url = Uri.parse(
      'https://myportfolio-4bfb0.web.app/assets/assets/resume/Shivam_Software_Engineer_Resume.pdf',
    );

    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);

    return Positioned(
      top: 0,
      left: 0,
      right: 0,

      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 24,
            vertical: 16,
          ),

          child: Container(
            height: isMobile ? 70 : 80,

            padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 32),

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.04),

              borderRadius: BorderRadius.circular(20),

              border: Border.all(color: Colors.white.withOpacity(0.06)),
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// LOGO
                Text(
                  "Shivam Chaudhari",
                  style: TextStyle(
                    fontSize: isMobile ? 18 : 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                /// DESKTOP NAVBAR
                if (isDesktop)
                  Row(
                    children: [
                      navbarItem(title: "Home", onTap: onHomeTap),

                      navbarItem(title: "Projects", onTap: onProjectsTap),

                      navbarItem(title: "Experience", onTap: onExperienceTap),

                      navbarItem(title: "Skills", onTap: onSkillsTap),

                      navbarItem(title: "About", onTap: onAboutTap),

                      navbarItem(title: "Contact", onTap: onContactTap),

                      const SizedBox(width: 24),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.cyan,
                          foregroundColor: Colors.black,

                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 18,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),

                        onPressed: () async {
                          await downloadResume();
                        },

                        child: const Text(
                          "Resume",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),

                /// MOBILE MENU
                if (!isDesktop)
                  IconButton(
                    onPressed: () {
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: const Color(0xFF111111),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(32),
                          ),
                        ),
                        builder: (_) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 32,
                            ),
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  mobileNavItem(
                                    title: "Home",
                                    onTap: onHomeTap,
                                    context: context,
                                  ),

                                  mobileNavItem(
                                    title: "Projects",
                                    onTap: onProjectsTap,
                                    context: context,
                                  ),

                                  mobileNavItem(
                                    title: "Experience",
                                    onTap: onExperienceTap,
                                    context: context,
                                  ),

                                  mobileNavItem(
                                    title: "Skills",
                                    onTap: onSkillsTap,
                                    context: context,
                                  ),

                                  mobileNavItem(
                                    title: "About",
                                    onTap: onAboutTap,
                                    context: context,
                                  ),

                                  mobileNavItem(
                                    title: "Contact",
                                    onTap: onContactTap,
                                    context: context,
                                  ),

                                  const SizedBox(height: 24),

                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.cyan,
                                        foregroundColor: Colors.black,
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 18,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                      ),
                                      onPressed: () {
                                        Navigator.pop(context);
                                        downloadResume();
                                      },
                                      child: const Text("Download Resume"),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                    icon: const Icon(Icons.menu_rounded),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget navbarItem({required String title, required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),

      child: MouseRegion(
        cursor: SystemMouseCursors.click,

        child: GestureDetector(
          onTap: onTap,

          child: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ),
      ),
    );
  }

  Widget mobileNavItem({
    required String title,
    required VoidCallback onTap,
    required BuildContext context,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
      ),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }
}
