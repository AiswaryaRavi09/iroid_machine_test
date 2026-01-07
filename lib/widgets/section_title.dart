import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final VoidCallback? onViewMoreTap;

  const SectionTitle({
    super.key,
    required this.title,
    this.onViewMoreTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (onViewMoreTap != null)
            TextButton(
              onPressed: onViewMoreTap,
              child: const Text('View More'),
            ),
        ],
      ),
    );
  }
}