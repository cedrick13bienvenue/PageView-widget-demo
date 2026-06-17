import 'package:flutter/material.dart';

// Reusable widget that renders one full-screen page
class PageCard extends StatelessWidget {
  // Data passed in from the parent — color, title, and icon per page
  final Color color;
  final String title;
  final IconData icon;

  const PageCard({
    super.key,
    required this.color,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // Fills the entire viewport with the page's background color
      color: color,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 120, color: Colors.white),
            const SizedBox(height: 24),
            Text(
              title,
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
