import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/responsive/responsive.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback? onProjectsTap;
  final VoidCallback? onResumeTap;

  const HeroSection({super.key, this.onProjectsTap, this.onResumeTap});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: isMobile ? 80 : 120,
      ),

      child: isMobile
          ? Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [heroContent(isMobile), const SizedBox(height: 50)],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: heroContent(isMobile)),

                const SizedBox(width: 60),

                Expanded(
                  child: Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        /// GLOW
                        Container(
                          height: 420,
                          width: 420,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                Colors.cyan.withOpacity(0.35),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),

                        /// IMAGE CARD
                        Container(
                          height: 500,
                          width: 380,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(32),
                            color: Colors.white.withOpacity(0.04),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.08),
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: Image.asset(
                              "assets/images/shivam.webp",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget heroContent(bool isMobile) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        /// TAG
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: Colors.cyan.withOpacity(0.12),
            border: Border.all(color: Colors.cyan.withOpacity(0.2)),
          ),
          child: const Text(
            "Flutter Developer • Mobile Engineer",
            style: TextStyle(color: Colors.cyan, fontWeight: FontWeight.w500),
          ),
        ),

        const SizedBox(height: 32),

        /// NAME
        Text(
          "Shivam\nChaudhari",
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            fontSize: isMobile ? 42 : 82,
            fontWeight: FontWeight.bold,
            height: 1,
          ),
        ),

        const SizedBox(height: 28),

        /// ANIMATED TEXT
        SizedBox(
          height: isMobile ? 70 : 50,
          child: AnimatedTextKit(
            repeatForever: true,
            animatedTexts: [
              FadeAnimatedText(
                "Mobile Software Engineer",
                textStyle: TextStyle(
                  fontSize: isMobile ? 24 : 34,
                  fontWeight: FontWeight.w600,
                  color: Colors.cyan,
                ),
              ),
              FadeAnimatedText(
                "Flutter Developer",
                textStyle: TextStyle(
                  fontSize: isMobile ? 24 : 34,
                  fontWeight: FontWeight.w600,
                  color: Colors.cyan,
                ),
              ),
              FadeAnimatedText(
                "Cross Platform Specialist",
                textStyle: TextStyle(
                  fontSize: isMobile ? 24 : 34,
                  fontWeight: FontWeight.w600,
                  color: Colors.cyan,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),

        /// DESCRIPTION
        SizedBox(
          width: isMobile ? double.infinity : 650,
          child: Text(
            "Mobile Software Engineer specializing in scalable Flutter applications for Android, iOS, and Web. Focused on clean architecture, high-performance systems, responsive dashboards, and production-ready products.",
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
            style: TextStyle(
              fontSize: isMobile ? 16 : 18,
              height: 1.9,
              color: Colors.white.withOpacity(0.75),
            ),
          ),
        ),

        const SizedBox(height: 42),

        /// BUTTONS
        Wrap(
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          spacing: 18,
          runSpacing: 18,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyan,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 22,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: onProjectsTap,
              child: const Text(
                "View Projects",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),

            OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.white.withOpacity(0.1)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 22,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: onResumeTap,
              child: const Text("Download Resume"),
            ),
          ],
        ),

        const SizedBox(height: 40),

        /// SOCIALS
        Wrap(
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          spacing: 20,
          runSpacing: 16,
          children: [
            socialItem(
              icon: Icons.email_outlined,
              title: "Email",
              value: "dev.shivamchaudhari@gmail.com",
              url: "mailto:dev.shivamchaudhari@gmail.com",
            ),

            socialItem(
              icon: Icons.code,
              title: "GitHub",
              value: "GitHub Profile",
              url: "https://github.com/DVLPR-SHIVAMCHAUDHARI",
            ),

            socialItem(
              icon: Icons.work_outline,
              title: "LinkedIn",
              value: "LinkedIn Profile",
              url: "https://www.linkedin.com/in/shivam-chaudhari-836b3924b",
            ),

            socialItem(
              icon: Icons.phone_outlined,
              title: "Phone",
              value: "+91 9021262585",
              url: "tel:+919021262585",
            ),
          ],
        ),
      ],
    );
  }
}

Widget socialItem({
  required IconData icon,
  required String title,
  required String value,
  required String url,
}) {
  return InkWell(
    borderRadius: BorderRadius.circular(18),
    onTap: () async {
      final uri = Uri.parse(url);

      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      }
    },
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withOpacity(0.04),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: Colors.cyan),

          const SizedBox(width: 10),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.5),
                ),
              ),

              const SizedBox(height: 2),

              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
