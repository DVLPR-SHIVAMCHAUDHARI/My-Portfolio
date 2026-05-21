import 'package:flutter/material.dart';
import 'package:portfolio/features/about/about_section.dart';
import 'package:portfolio/features/contact/contact_section.dart';
import 'package:portfolio/features/experience/experience_section.dart';
import 'package:portfolio/features/footer/footer_section.dart';
import 'package:portfolio/features/hero/hero_section.dart';
import 'package:portfolio/features/navbar/navbar_section.dart';
import 'package:portfolio/features/projects/project_section.dart';

import 'package:portfolio/features/skills/skills_section.dart';
import 'package:url_launcher/url_launcher.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final homeKey = GlobalKey();
  final projectsKey = GlobalKey();
  final experienceKey = GlobalKey();
  final skillsKey = GlobalKey();
  final aboutKey = GlobalKey();
  final contactKey = GlobalKey();

  void scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOut,
    );
  }

  Future<void> downloadResume() async {
    final Uri url = Uri.parse(
      'https://myportfolio-4bfb0.web.app/assets/assets/resume/Shivam_Software_Engineer_Resume.pdf',
    );

    await launchUrl(url, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  key: homeKey,
                  child: HeroSection(
                    onProjectsTap: () => scrollToSection(projectsKey),
                    onResumeTap: () async {
                      downloadResume();
                    },
                  ),
                ),

                Container(key: projectsKey, child: const ProjectsSection()),

                Container(key: experienceKey, child: const ExperienceSection()),

                Container(key: skillsKey, child: const SkillsSection()),

                Container(key: aboutKey, child: const AboutSection()),

                Container(key: contactKey, child: const ContactSection()),

                const FooterSection(),
              ],
            ),
          ),

          NavbarSection(
            onHomeTap: () => scrollToSection(homeKey),

            onProjectsTap: () => scrollToSection(projectsKey),

            onExperienceTap: () => scrollToSection(experienceKey),

            onSkillsTap: () => scrollToSection(skillsKey),

            onAboutTap: () => scrollToSection(aboutKey),

            onContactTap: () => scrollToSection(contactKey),
          ),
        ],
      ),
    );
  }
}
