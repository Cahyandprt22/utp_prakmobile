import 'package:flutter/material.dart';

class VideoDetailScreen extends StatelessWidget {
  final String image;
  final String title;
  final String channel;
  final String views;
  final String time;
  final String profile;

  const VideoDetailScreen({
    super.key,
    required this.image,
    required this.title,
    required this.channel,
    required this.views,
    required this.time,
    required this.profile,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F0F),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Now Playing",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// =======================
            /// GAMBAR VIDEO
            /// =======================
            Image.asset(image),

            const SizedBox(height: 10),

            /// =======================
            /// JUDUL VIDEO
            /// =======================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// =======================
            /// CHANNEL + SUBSCRIBE
            /// =======================
            ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(profile),
              ),
              title: Text(
                channel,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              subtitle: Text(
                "$views · $time",
                style: const TextStyle(color: Colors.white70),
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white12,
                ),
                child: const Text(
                  "Subscribe",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 10),

            /// =======================
            /// KOLOM KOMENTAR
            /// =======================
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                "Komentar",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: const [
                  CircleAvatar(
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Bagikan pemikiran Anda...",
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// =======================
            /// VIDEO REKOMENDASI
            /// =======================
            _rekomendasiItem(
              image: "assets/images/kartun.jpeg",
              title: "Kisah Gajah Anak Baik",
              channel: "Kartun Animasi",
              views: "1,2 jt x ditonton",
              time: "2 tahun lalu",
            ),

            _rekomendasiItem(
              image: "assets/images/bola.jpeg",
              title: "Full Backs Fatality! Gol Tercepat!",
              channel: "Sepak Bola ID",
              views: "220 rb x ditonton",
              time: "6 hari lalu",
            ),

            _rekomendasiItem(
              image: "assets/images/memasak.jpeg",
              title: "Masak Ayam Pedas Enak Murah Simpel",
              channel: "Dapur Enak",
              views: "98 rb x ditonton",
              time: "3 minggu lalu",
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  /// =======================
  /// ITEM VIDEO REKOMENDASI
  /// =======================
  Widget _rekomendasiItem({
    required String image,
    required String title,
    required String channel,
    required String views,
    required String time,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 150,
            child: Image.asset(image),
          ),
          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  channel,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                Text(
                  "$views · $time",
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
