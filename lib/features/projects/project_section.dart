/// PROJECTS SECTION
library;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/responsive/responsive.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: isMobile ? 80 : 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Selected Projects",
            style: TextStyle(
              fontSize: isMobile ? 32 : 42,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            "Production-grade applications, enterprise dashboards and scalable mobile systems.",
            style: TextStyle(
              fontSize: isMobile ? 15 : 18,
              height: 1.7,
              color: Colors.white.withOpacity(0.7),
            ),
          ),

          SizedBox(height: isMobile ? 40 : 60),

          /// RESHIMGATHI
          projectCard(
            link: true,
            playStoreUrl:
                "https://play.google.com/store/apps/details?id=dev.probity.reshimgathi",
            url: "assets/images/reshimgathi.webp",
            isMobile: isMobile,
            title: "Reshimgathi Matrimony",
            description:
                "Live production matrimony platform developed for Android with matchmaking workflows, authentication systems, profile management and scalable API-driven architecture.",
            tech: [
              "Flutter",
              "REST APIs",
              "Authentication",
              "Play Store",
              "Production App",
            ],
          ),

          SizedBox(height: isMobile ? 28 : 40),

          /// MILAN MANDAP
          projectCard(
            link: true,
            playStoreUrl:
                "https://play.google.com/store/apps/details?id=com.milanmandap.app",
            url: "assets/images/milanmandap.webp",
            isMobile: isMobile,
            reverse: true,
            title: "Milan Mandap Matrimony Platform",
            description:
                "Scalable matrimony application featuring multilingual support, real-time communication workflows, secure authentication and modular Flutter architecture.",
            tech: [
              "Flutter",
              "BLoC",
              "Localization",
              "Firebase",
              "Realtime Features",
            ],
          ),

          SizedBox(height: isMobile ? 28 : 40),

          /// OK BARTER
          projectCardWithoutImage(
            isMobile: isMobile,
            title: "Ok Barter Admin Dashboard",
            description:
                "Business operations and workflow management platform with responsive dashboards, structured API integration and role-based management systems.",
            tech: [
              "Flutter Web",
              "Dashboard",
              "Role-based Access",
              "Responsive UI",
              "API Integration",
            ],
          ),

          SizedBox(height: isMobile ? 28 : 40),

          /// CAR BUDDY
          projectCardWithoutImage(
            isMobile: isMobile,
            title: "Car Buddy Management System",
            description:
                "Automotive management and workflow application with structured operational modules, responsive dashboards and scalable feature architecture.",
            tech: [
              "Flutter",
              "Management System",
              "Responsive UI",
              "REST APIs",
              "Workflow Modules",
            ],
          ),

          SizedBox(height: isMobile ? 28 : 40),

          /// INVENTORY
          projectCard(
            url: "assets/images/inventory.webp",
            isMobile: isMobile,
            title: "Inventory & Warehouse Management",
            description:
                "Enterprise inventory and warehouse management system featuring reporting dashboards, operational tracking, server-side pagination and scalable workflows.",
            tech: [
              "Flutter",
              "BLoC",
              "Pagination",
              "REST APIs",
              "Responsive Dashboard",
            ],
          ),

          SizedBox(height: isMobile ? 28 : 40),

          /// ENERGY
          projectCard(
            url: "assets/images/energy.webp",
            isMobile: isMobile,
            reverse: true,
            title: "Energy Monitoring Dashboard",
            description:
                "Industrial energy monitoring platform designed for real-time analytics, operational insights and large-scale data visualization workflows.",
            tech: [
              "Flutter Web",
              "Charts",
              "Realtime Data",
              "Analytics",
              "IoT Monitoring",
            ],
          ),

          SizedBox(height: isMobile ? 28 : 40),

          /// FLOOD
          projectCard(
            url: "assets/images/flood.webp",
            isMobile: isMobile,
            title: "Flood Monitoring System",
            description:
                "Real-time environmental monitoring and alert platform for operational tracking, live updates and responsive monitoring dashboards.",
            tech: [
              "Flutter",
              "Realtime Monitoring",
              "Alert System",
              "Dashboard",
              "Firebase",
            ],
          ),

          SizedBox(height: isMobile ? 28 : 40),

          /// LOGISTICS
          projectCard(
            url: "assets/images/warehouse.webp",
            isMobile: isMobile,
            reverse: true,
            title: "Logistics & Operations Management",
            description:
                "Operational logistics platform focused on workflow tracking, transport operations, reporting systems and scalable management architecture.",
            tech: [
              "Flutter",
              "Operations Workflow",
              "Tracking",
              "Management System",
              "REST APIs",
            ],
          ),
        ],
      ),
    );
  }

  Widget projectCard({
    bool link = false,
    required String url,
    required bool isMobile,
    bool reverse = false,
    required String title,
    required String description,
    required List<String> tech,
    String? playStoreUrl,
  }) {
    Future<void> launchLink(String url) async {
      final Uri uri = Uri.parse(url);

      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        throw Exception('Could not launch $url');
      }
    }

    final image = Container(
      height: isMobile ? 220 : 320,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Image.asset(url, fit: BoxFit.cover, width: double.infinity),
    );

    final content = Padding(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 0 : 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: isMobile ? 24 : 32,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          Text(
            description,
            style: TextStyle(
              fontSize: isMobile ? 14 : 16,
              height: 1.9,
              color: Colors.white.withOpacity(0.7),
            ),
          ),

          const SizedBox(height: 24),

          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: tech.map((e) {
              return Container(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 12 : 16,
                  vertical: isMobile ? 8 : 10,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.cyan.withOpacity(0.12),
                  border: Border.all(color: Colors.cyan.withOpacity(0.18)),
                ),
                child: Text(e, style: TextStyle(fontSize: isMobile ? 12 : 13)),
              );
            }).toList(),
          ),

          if (link) ...[
            const SizedBox(height: 28),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 24,
                  vertical: isMobile ? 16 : 18,
                ),
                backgroundColor: Colors.cyan,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                if (playStoreUrl != null) {
                  launchLink(playStoreUrl);
                }
              },
              child: const Text("Play Store"),
            ),
          ],
        ],
      ),
    );

    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        color: Colors.white.withOpacity(0.03),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [image, const SizedBox(height: 20), content],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: reverse
                  ? [
                      Expanded(child: content),
                      const SizedBox(width: 40),
                      Expanded(child: image),
                    ]
                  : [
                      Expanded(child: image),
                      const SizedBox(width: 40),
                      Expanded(child: content),
                    ],
            ),
    );
  }
}

Widget projectCardWithoutImage({
  required bool isMobile,
  required String title,
  required String description,
  required List<String> tech,
}) {
  return Container(
    padding: EdgeInsets.all(isMobile ? 20 : 32),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(32),
      color: Colors.white.withOpacity(0.03),
      border: Border.all(color: Colors.white.withOpacity(0.05)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isMobile ? 24 : 32,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 18),

        Text(
          description,
          style: TextStyle(
            fontSize: isMobile ? 14 : 16,
            height: 1.9,
            color: Colors.white.withOpacity(0.7),
          ),
        ),

        const SizedBox(height: 24),

        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: tech.map((e) {
            return Container(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 12 : 16,
                vertical: isMobile ? 8 : 10,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: Colors.cyan.withOpacity(0.12),
                border: Border.all(color: Colors.cyan.withOpacity(0.18)),
              ),
              child: Text(e, style: TextStyle(fontSize: isMobile ? 12 : 13)),
            );
          }).toList(),
        ),
      ],
    ),
  );
}
