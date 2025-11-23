import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final String name;
  final String email;
  final String photo;

  const ProfileScreen({
    super.key,
    required this.name,
    required this.email,
    required this.photo,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // =========================
              // PROFILE HEADER
              // =========================
              Row(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage(photo),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        email,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // =========================
              // TOMBOL ATAS
              // =========================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _menuButton(Icons.switch_account, "Ganti akun"),
                  _menuButton(Icons.account_circle_outlined, "Akun Google"),
                  _menuButton(Icons.shield, "Mode Samaran"),
                ],
              ),

              const SizedBox(height: 25),

              // =========================
              // HISTORI
              // =========================
              _title("Histori"),
              _videoBlock(),

              const SizedBox(height: 20),

              // =========================
              // PLAYLIST
              // =========================
              _title("Playlist"),
              _playlistBlock(),

              const SizedBox(height: 20),

              // =========================
              // MENU BAWAH
              // =========================
              _menuItem(Icons.play_circle_fill, "Video Anda"),
              _menuItem(Icons.download, "Download"),
              _menuItem(Icons.movie, "Film"),
              _menuItem(Icons.bar_chart, "Waktu tonton"),

              const SizedBox(height: 25),

              // =========================
              // PREMIUM SECTION
              // =========================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white10,
                ),
                child: Row(
                  children: [
                    const Icon(Icons.play_circle_fill,
                        color: Colors.white, size: 26),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        "Dapatkan YouTube Premium",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.white),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // =========================
              // FOOTER / BAGIAN KOSONG
              // =========================
              Center(
                child: Text(
                  "© 2025 YouTube Clone - Cahya Nayla",
                  style: TextStyle(
                    color: Colors.white30,
                    fontSize: 12,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================================
  // COMPONENTS
  // =====================================================================

  Widget _menuButton(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.white12,
          radius: 23,
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }

  Widget _menuItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      trailing: const Icon(Icons.chevron_right, color: Colors.white),
    );
  }

  Widget _title(String t) {
    return Text(
      t,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _videoBlock() {
    return SizedBox(
      height: 120,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _videoCard("assets/images/makan.jpeg", "ALASKAN KING CRAB"),
          _videoCard("assets/images/kartun.jpeg", "Mix Saya"),
          _videoCard("assets/images/rendang.jpeg", "Mix Baru"),
        ],
      ),
    );
  }

  Widget _videoCard(String img, String title) {
    return Container(
      width: 170,
      margin: const EdgeInsets.only(right: 10, top: 10),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(img, height: 90, width: 170, fit: BoxFit.cover),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 12),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          )
        ],
      ),
    );
  }

  Widget _playlistBlock() {
    return SizedBox(
      height: 130,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _videoCard("assets/images/memasak.jpeg", "Video yang disukai"),
          _videoCard("assets/images/bola.jpeg", "Tonton nanti"),
          _videoCard("assets/images/makan.jpeg", "Video yang anda simpan"),
        ],
      ),
    );
  }
}
