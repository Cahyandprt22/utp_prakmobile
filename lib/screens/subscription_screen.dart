import 'package:flutter/material.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> videos = [
      {
        'thumbnail': 'assets/images/bola.jpeg',
        'title': 'Gol Spektakuler! Pertandingan Futsal Antar Kampus Memanas!',
        'channel': 'Bola Channel ID',
        'views': '820 rb x ditonton',
        'time': '2 hari yang lalu',
      },
      {
        'thumbnail': 'assets/images/kartun.jpeg',
        'title': 'Petualangan Si Kucing & Ayam — Episode Terbaru!',
        'channel': 'Kartun Hewan Kids',
        'views': '1,1 jt x ditonton',
        'time': '5 hari yang lalu',
      },
      {
        'thumbnail': 'assets/images/memasak.jpeg',
        'title': 'Resep Ayam Kecap Simpel — Masak 10 Menit!',
        'channel': 'Nadia Masak',
        'views': '95 rb x ditonton',
        'time': '1 jam yang lalu',
      },
      {
        'thumbnail': 'assets/images/makan.jpeg',
        'title': 'Mukbang Ayam Geprek Level 10 — Pedesnya Sampai Nangis!',
        'channel': 'Merry Mukbang',
        'views': '660 rb x ditonton',
        'time': '1 hari yang lalu',
      },
      {
        'thumbnail': 'assets/images/rendang.jpeg',
        'title': 'Masaji Chang — Coba Masak Rendang Versi Korea!',
        'channel': 'Masaji Chang',
        'views': '402 rb x ditonton',
        'time': '3 hari yang lalu',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0.3,
        title: Row(
          children: [
            Image.asset('assets/images/youtube.png', height: 25),
            const SizedBox(width: 8),
            const Text(
              "Subscriptions",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            )
          ],
        ),
        actions: const [
          Icon(Icons.cast, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.notifications_none, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.search, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // STORY =========================================================
          SizedBox(
            height: 95,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: const [
                StoryItem('assets/images/bola.jpeg', 'BOLA ID'),
                StoryItem('assets/images/kartun.jpeg', 'KARTUN'),
                StoryItem('assets/images/memasak.jpeg', 'MASAK'),
                StoryItem('assets/images/makan.jpeg', 'MERRY'),
                StoryItem('assets/images/rendang.jpeg', 'MASAJI'),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // FILTER =========================================================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Wrap(
              spacing: 8,
              children: const [
                FilterChipItem('Semua', true),
                FilterChipItem('Hari ini', false),
                FilterChipItem('Video', false),
                FilterChipItem('Shorts', false),
                FilterChipItem('Live', false),
                FilterChipItem('Podcast', false),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // PALING RELEVAN =================================================
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              'Paling relevan',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 15),

          // LIST VIDEO — SCROLLABLE =======================================
          Expanded(
            child: ListView.builder(
              itemCount: videos.length,
              itemBuilder: (context, index) {
                final video = videos[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      video['thumbnail']!,
                      fit: BoxFit.cover,
                    ),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                      title: Text(
                        video['title']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      subtitle: Text(
                        '${video['channel']} • ${video['views']} • ${video['time']}',
                        style: const TextStyle(color: Colors.white70),
                      ),
                      trailing: const Icon(Icons.more_vert, color: Colors.white),
                    ),
                    const SizedBox(height: 10),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


// STORY ITEM ================================================================
class StoryItem extends StatelessWidget {
  final String image;
  final String title;
  const StoryItem(this.image, this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        children: [
          CircleAvatar(
            backgroundImage: AssetImage(image),
            radius: 28,
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(fontSize: 11, color: Colors.white),
          ),
        ],
      ),
    );
  }
}


// FILTER CHIP ================================================================
class FilterChipItem extends StatelessWidget {
  final String label;
  final bool selected;
  const FilterChipItem(this.label, this.selected, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.white : Colors.grey.shade800,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? Colors.black : Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
