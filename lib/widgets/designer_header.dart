import 'package:flutter/material.dart';

class DesignerHeader extends StatelessWidget {
  final String name;
  final String title;
  final String imageUrl;
  final bool isFollowing;
  final VoidCallback onFollowTap;

  const DesignerHeader({
    super.key,
    required this.name,
    required this.title,
    required this.imageUrl,
    required this.isFollowing,
    required this.onFollowTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.white,
            child: imageUrl.isNotEmpty
                ? ClipOval(
              child: Image.network(
                imageUrl,
                width: 120,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.person, size: 60);
                },
              ),
            )
                : const Icon(Icons.person, size: 60),
          ),
          const SizedBox(height: 16),
          Text(
            name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: onFollowTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isFollowing ? Colors.grey : Colors.white,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Text(isFollowing ? 'Following' : 'Follow'),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.favorite_border),
                color: Colors.white,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white24,
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.share),
                color: Colors.white,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white24,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}