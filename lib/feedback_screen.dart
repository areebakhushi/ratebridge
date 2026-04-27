import 'package:flutter/material.dart';

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Define the theme colors based on the HTML/CSS source
    const Color backgroundDark = Color(0xFF000000);
    const Color primaryTeal = Color(0xFF26E7E0);

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        backgroundColor: backgroundDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Colors.white, size: 32),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: const Text(
          'Feedback',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: const [
          FeedbackCard(
            name: 'Project Manager',
            date: 'JUNE 10, 2024',
            rating: 5,
            comment: 'Excellent quality cement. Mixed well and set quickly with a smooth finish. Very satisfied. Delivery was on time.',
            imagePath: 'assets/project_manager.png', // Using local asset
          ),
          FeedbackCard(
            name: 'Site Supervisor',
            date: 'JUNE 9, 2024',
            rating: 4,
            comment: 'Some setting time was longer than expected, but minor tears in packaging caused slight spillage. Good product otherwise.',
            imagePath: 'assets/supervisor.png', // Using local asset
          ),
          FeedbackCard(
            name: 'Site Materials Handler',
            date: 'JUNE 8, 2024',
            rating: 3,
            comment: 'Product is consistent but the logistical handling at the depot needs improvement.',
            imagePath: 'assets/site_materail_handler.png', // Using local asset
          ),
        ],
      ),
    );
  }
}

class FeedbackCard extends StatelessWidget {
  final String name;
  final String date;
  final int rating;
  final String comment;
  final String imagePath;

  const FeedbackCard({
    super.key,
    required this.name,
    required this.date,
    required this.rating,
    required this.comment,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF000000), // Match background
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white24, width: 1), // Width 1 grey border
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Avatar, Name, and Date
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: const Color(0xFF27272A),
                backgroundImage: AssetImage(imagePath), // Switched to AssetImage
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    date,
                    style: const TextStyle(
                      color: Color(0xFF71717A),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Rating Stars
          Row(
            children: List.generate(5, (index) {
              return Icon(
                index < rating ? Icons.star : Icons.star,
                size: 20,
                color: index < rating ? const Color(0xFF26E7E0) : const Color(0xFF3F3F46),
              );
            }),
          ),
          const SizedBox(height: 16),

          // Feedback Text
          Text(
            comment,
            style: const TextStyle(
              color: Color(0xFFD4D4D8),
              fontSize: 15,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}