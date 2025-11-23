import 'package:flutter/material.dart';

class ShortsScreen extends StatelessWidget {
  static const String route = '/shorts';

  const ShortsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView(
        scrollDirection: Axis.vertical,
        children: const [
          ShortsItem(
            username: '@MakanEnak',
            title: 'SEAFOOD PEDAS GILA!!',
            likes: '138 rb',
            comments: '688',
            shares: '2',
            image: 'assets/images/makan.jpeg',
          ),
          ShortsItem(
            username: '@RendangNusantara',
            title: 'RENDANG PALING ENAK🔥',
            likes: '201 rb',
            comments: '1.2 rb',
            shares: '5',
            image: 'assets/images/rendang.jpeg',
          ),
        ],
      ),
    );
  }
}

class ShortsItem extends StatelessWidget {
  final String image;
  final String username;
  final String title;
  final String likes;
  final String comments;
  final String shares;

  const ShortsItem({
    super.key,
    required this.image,
    required this.username,
    required this.title,
    required this.likes,
    required this.comments,
    required this.shares,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // BACKGROUND IMAGE
        Positioned.fill(
          child: Image.asset(
            image,
            fit: BoxFit.cover,
          ),
        ),

        // RIGHT BUTTONS
        Positioned(
          right: 16,
          bottom: 110,
          child: Column(
            children: [
              Icon(Icons.thumb_up, color: Colors.white, size: 32),
              const SizedBox(height: 4),
              Text(likes, style: const TextStyle(color: Colors.white)),
              const SizedBox(height: 24),

              Icon(Icons.comment, color: Colors.white, size: 32),
              const SizedBox(height: 4),
              Text(comments, style: const TextStyle(color: Colors.white)),
              const SizedBox(height: 24),

              Icon(Icons.share, color: Colors.white, size: 32),
              const SizedBox(height: 4),
              Text(shares, style: const TextStyle(color: Colors.white)),
            ],
          ),
        ),

        // USERNAME + TITLE
        Positioned(
          left: 16,
          bottom: 50,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                username,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
