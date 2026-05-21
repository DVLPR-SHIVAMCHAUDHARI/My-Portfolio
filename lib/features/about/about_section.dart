/// ABOUT SECTION
library;

import 'package:flutter/material.dart';

import '../../core/responsive/responsive.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,

      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 100,
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "About Me",
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: isMobile ? double.infinity : 800,

            child: Text(
              "Product-focused Flutter developer with experience building scalable mobile and web applications for inventory systems, industrial workflows, enterprise dashboards, and API-driven platforms. Focused on clean architecture, responsive UI systems, and high-performance application development.",
              style: TextStyle(
                fontSize: 18,
                height: 1.9,
                color: Colors.white.withOpacity(0.75),
              ),
            ),
          ),

          const SizedBox(height: 60),

          Wrap(
            spacing: 24,
            runSpacing: 24,

            children: [
              statCard("2+", "Years Experience"),

              statCard("4+", "Major Projects"),

              statCard("10+", "Production Features"),

              statCard("Flutter", "Cross Platform"),
            ],
          ),
        ],
      ),
    );
  }

  Widget statCard(String value, String label) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(28),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withOpacity(0.03),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.cyan,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}
