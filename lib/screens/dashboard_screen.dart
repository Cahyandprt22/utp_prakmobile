import 'package:flutter/material.dart';
import 'video_detail_screen.dart';
import 'shorts_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  static const String route = '/dashboard';

  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F0F),
        elevation: 0,
        title: Image.asset(
          "assets/images/youtube.png",
          height: 28,
        ),
        actions: const [
          Icon(Icons.cast, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.notifications_none, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.search, color: Colors.white),
          SizedBox(width: 15),
        ],
      ),

      body: _buildBody(),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0F0F0F),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: "Beranda",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle_fill),
            label: "Shorts",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: "Tambah",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.subscriptions),
            label: "Subscription",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Anda",
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentIndex) {
      case 1:
        return const ShortsScreen();
      case 3:
        return _subscriptionPage();

      case 4:
        return const ProfileScreen(
          name: "Cahya Nayla",
          email: "nailacahya580@gmail.com",
          photo: "assets/images/fotoku.jpg",
        );

      default:
        return _homePage();
    }
  }

  // ==============================  
  // SUBSCRIPTION PAGE
  // ==============================
  Widget _subscriptionPage() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Subscriptions",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildChannelItem("assets/images/bola.jpeg", "Bola"),
                      _buildChannelItem("assets/images/kartun.jpeg", "Kartun"),
                      _buildChannelItem("assets/images/memasak.jpeg", "Masak"),
                      _buildChannelItem("assets/images/makan.jpeg", "Food"),
                      _buildChannelItem("assets/images/rendang.jpeg", "Chef"),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
          _sectionDivider(),

          _subscriptionItem(
            profile: "assets/images/kartun.jpeg",
            name: "Kartun Animasi",
          ),
          _subscriptionItem(
            profile: "assets/images/bola.jpeg",
            name: "Sepak Bola ID",
          ),
          _subscriptionItem(
            profile: "assets/images/memasak.jpeg",
            name: "Dapur Enak",
          ),

          const SizedBox(height: 10),
          _sectionDivider(),

          _videoItem(
            image: "assets/images/kartun.jpeg",
            profile: "assets/images/kartun.jpeg",
            title: "Kisah Gajah Anak Baik",
            channel: "Kartun Animasi",
            views: "1,2 jt x ditonton",
            time: "2 tahun lalu",
            duration: "12:02",
          ),

          _videoItem(
            image: "assets/images/bola.jpeg",
            profile: "assets/images/bola.jpeg",
            title: "Gol Tercepat 2025!",
            channel: "Sepak Bola ID",
            views: "220 rb x ditonton",
            time: "6 hari lalu",
            duration: "08:44",
          ),
        ],
      ),
    );
  }

  Widget _subscriptionItem({required String profile, required String name}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundImage: AssetImage(profile),
          ),
          const SizedBox(width: 12),
          Text(
            name,
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _sectionDivider() {
    return Container(
      height: 1,
      width: double.infinity,
      color: Colors.white12,
      margin: const EdgeInsets.symmetric(vertical: 10),
    );
  }

  // ==============================  
  // HOME PAGE  
  // ==============================
  Widget _homePage() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 10),

          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              children: [
                _topic("Semua"),
                _topic("Mix"),
                _topic("Music"),
                _topic("Live"),
                _topic("Komedi"),
              ],
            ),
          ),

          const SizedBox(height: 10),

          _videoItem(
            image: "assets/images/kartun.jpeg",
            profile: "assets/images/kartun.jpeg",
            title: "Kisah Gajah Anak Baik",
            channel: "Kartun Animasi",
            views: "1,2 jt x ditonton",
            time: "2 tahun lalu",
            duration: "12:02",
          ),

          _videoItem(
            image: "assets/images/bola.jpeg",
            profile: "assets/images/bola.jpeg",
            title: "Full Backs Fatality! Gol Tercepat 2025!!",
            channel: "Sepak Bola ID",
            views: "220 rb x ditonton",
            time: "6 hari lalu",
            duration: "08:44",
          ),

          _videoItem(
            image: "assets/images/memasak.jpeg",
            profile: "assets/images/memasak.jpeg",
            title: "Masak Ayam Bumbu Pedas — Enak & Anti Ribet!",
            channel: "Dapur Enak",
            views: "98 rb x ditonton",
            time: "3 minggu lalu",
            duration: "10:18",
          ),
        ],
      ),
    );
  }

  Widget _topic(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white12,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }

  // ==============================  
  // VIDEO ITEM  
  // ==============================
  Widget _videoItem({
    required String image,
    required String profile,
    required String title,
    required String channel,
    required String views,
    required String time,
    required String duration,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => VideoDetailScreen(
              title: title,
              image: image,
              channel: channel,
              views: views,
              time: time,
              profile: profile,
            ),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔥 FIX OVERFLOW DI SINI
          SizedBox(
            height: 220,
            width: double.infinity,
            child: Image.asset(
              image,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage(profile),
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
                          fontSize: 16,
                          height: 1.2,
                        ),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        "$channel · $views · $time",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==============================  
  // CHANNEL ITEM  
  // ==============================
  Widget _buildChannelItem(String img, String label) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage(img),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
