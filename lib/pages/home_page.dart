import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../widgets/bottom_nav.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(15),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Good Evening",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // FOTO PROFIL
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProfilePage(),
                        ),
                      );
                    },

                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),

                      child: const CircleAvatar(
                        radius: 18,
                        backgroundImage: AssetImage("assets/profile.jpg"),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // PLAYLIST
              sectionTitle("Your Playlists"),

              const SizedBox(height: 15),

              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),

                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2.8,

                children: [
                  playlistCard("Raim Laode", "assets/raim.jpg"),

                  playlistCard("Sheila On 7", "assets/sheila.jpg"),

                  playlistCard("Fiersa Besari", "assets/fiersa.jpg"),

                  playlistCard("For Revenge", "assets/revenge.jpg"),
                ],
              ),

              const SizedBox(height: 25),

              // RECENTLY PLAYED
              sectionTitle("Recently Played"),

              const SizedBox(height: 15),

              musicCard("Starboy", "The Weeknd", "assets/starboy.jpg"),

              musicCard("Paradise", "Coldplay", "assets/paradise.jpg"),

              musicCard("Believer", "Imagine Dragons", "assets/believer.jpg"),

              const SizedBox(height: 25),

              // KOLEKSI LAGU
              sectionTitle("Koleksi Lagu"),

              const SizedBox(height: 15),

              musicCard("Perfect", "Ed Sheeran", "assets/perfect.jpg"),

              musicCard(
                "Blinding Lights",
                "The Weeknd",
                "assets/blinding_lights.jpg",
              ),

              musicCard(
                "Someone Like You",
                "Adele",
                "assets/someone_like_you.jpg",
              ),

              musicCard(
                "Until I Found You",
                "Stephen Sanchez",
                "assets/until_i_found_you.jpg",
              ),

              musicCard("Photograph", "Ed Sheeran", "assets/photograph.jpg"),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),

      // BOTTOM NAVBAR
      bottomNavigationBar: const SpotifyBottomNav(selectedIndex: 0),
    );
  }

  // JUDUL SECTION
  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  // CARD PLAYLIST
  Widget playlistCard(String title, String image) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(8),
      ),

      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              bottomLeft: Radius.circular(8),
            ),

            child: Image.asset(image, width: 55, height: 55, fit: BoxFit.cover),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // CARD LAGU
  Widget musicCard(String title, String artist, String image) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(10),
      ),

      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),

            child: Image.asset(image, width: 55, height: 55, fit: BoxFit.cover),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  artist,
                  style: const TextStyle(color: Colors.white60, fontSize: 13),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {},

            icon: const Icon(
              Icons.play_circle_fill,
              color: Color(0xFF1DB954),
              size: 35,
            ),
          ),
        ],
      ),
    );
  }
}
