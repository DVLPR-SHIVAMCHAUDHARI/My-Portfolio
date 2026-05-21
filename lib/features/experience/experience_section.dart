/// EXPERIENCE SECTION
library;

import 'package:flutter/material.dart';

import '../../core/responsive/responsive.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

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
            "Experience",
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 60),

          timelineCard(
            company: "Unimesh Technologies",
            role: "Flutter Developer",
            duration: "jul 2025 - Present",
            points: [
              "Built inventory and warehouse management systems",
              "Implemented API-driven dashboards",
              "Worked on reporting and pagination systems",
              "Optimized application performance",
            ],
          ),

          const SizedBox(height: 40),

          timelineCard(
            company: "Probity IT Services",
            role: "Flutter Developer",
            duration: "jan 2024 - jul 2025",
            points: [
              "Developed scalable Flutter applications",
              "Implemented responsive UI systems",
              "Worked on production deployments",
              "Integrated REST APIs and authentication",
            ],
          ),
        ],
      ),
    );
  }

  Widget timelineCard({
    required String company,
    required String role,
    required String duration,
    required List<String> points,
  }) {
    return Container(
      padding: const EdgeInsets.all(32),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withOpacity(0.03),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            company,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          Text(role, style: const TextStyle(fontSize: 18, color: Colors.cyan)),

          const SizedBox(height: 8),

          Text(
            duration,
            style: TextStyle(color: Colors.white.withOpacity(0.6)),
          ),

          const SizedBox(height: 24),

          ...points.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 12),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: CircleAvatar(
                      radius: 3,
                      backgroundColor: Colors.cyan,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      e,
                      style: TextStyle(
                        height: 1.7,
                        color: Colors.white.withOpacity(0.8),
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
}
