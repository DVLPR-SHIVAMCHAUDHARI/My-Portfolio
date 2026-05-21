/// FOOTER SECTION
library;

import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),

      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
      ),

      child: Column(
        children: [
          Text(
            "Built with Flutter Web",
            style: TextStyle(color: Colors.white.withOpacity(0.6)),
          ),

          const SizedBox(height: 12),

          Text(
            "© 2026 Shivam Chaudhari",
            style: TextStyle(color: Colors.white.withOpacity(0.4)),
          ),
        ],
      ),
    );
  }
}
