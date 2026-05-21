/// CONTACT SECTION
library;

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/responsive/responsive.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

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
        children: [
          const Text(
            "Contact",
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 24),

          Text(
            "Let's build something impactful together.",
            textAlign: TextAlign.center,

            style: TextStyle(
              fontSize: 18,
              color: Colors.white.withOpacity(0.7),
            ),
          ),

          const SizedBox(height: 60),

          Container(
            width: isMobile ? double.infinity : 700,

            padding: const EdgeInsets.all(40),

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              color: Colors.white.withOpacity(0.03),
            ),

            child: Column(
              children: [
                contactTile(
                  icon: Icons.email_outlined,
                  title: "Email",
                  value: "dev.shivamchaudhari@gmail.com",
                ),

                const SizedBox(height: 24),

                contactTile(
                  icon: FontAwesomeIcons.linkedin,
                  title: "LinkedIn",
                  value: "linkedin.com/in/shivam-chaudhari-836b3924b",
                ),

                const SizedBox(height: 24),

                contactTile(
                  icon: FontAwesomeIcons.github,
                  title: "GitHub",
                  value: "github.com/DVLPR-SHIVAMCHAUDHARI",
                ),

                const SizedBox(height: 24),

                contactTile(
                  icon: Icons.phone_outlined,
                  title: "Phone",
                  value: "+91 9021262585",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget contactTile({
    required dynamic icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          height: 56,
          width: 56,

          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.cyan.withOpacity(0.12),
          ),

          child: Center(
            child: icon is IconData
                ? Icon(icon, color: Colors.cyan)
                : FaIcon(icon, color: Colors.cyan),
          ),
        ),

        const SizedBox(width: 20),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withOpacity(0.6),
                ),
              ),

              const SizedBox(height: 6),

              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
