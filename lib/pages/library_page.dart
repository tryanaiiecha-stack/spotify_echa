import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../widgets/bottom_nav.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),

          child: Column(
            children: [
              // HEADER
              Row(
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: Color(0xFF1DB954),
                    child: Icon(Icons.person, color: Colors.white),
                  ),

                  const SizedBox(width: 12),

                  const Text(
                    "Koleksi Kamu",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.search, color: Colors.white),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.add, color: Colors.white),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // FILTER
              Row(
                children: [
                  filterButton("Playlist"),

                  const SizedBox(width: 10),

                  filterButton("Album"),

                  const SizedBox(width: 10),

                  filterButton("Artis"),
                ],
              ),

              const SizedBox(height: 20),

              // SORT
              const Row(
                children: [
                  Icon(Icons.swap_vert, color: Colors.white70),

                  SizedBox(width: 5),

                  Text("Terbaru", style: TextStyle(color: Colors.white70)),
                ],
              ),

              const SizedBox(height: 15),

              // DAFTAR KOLEKSI
              Expanded(
                child: ListView(
                  children: [
                    libraryItem("Raim Laode", "Artis", "assets/raim.jpg"),

                    libraryItem("Sheila On 7", "Band", "assets/sheila.jpg"),

                    libraryItem("Fiersa Besari", "Artis", "assets/fiersa.jpg"),

                    libraryItem("For Revenge", "Band", "assets/revenge.jpg"),

                    libraryItem(
                      "Lagu yang Disukai",
                      "Playlist • 120 lagu",
                      "assets/starboy.jpg",
                    ),

                    libraryItem(
                      "Favorit Saya",
                      "Playlist • 50 lagu",
                      "assets/perfect.jpg",
                    ),

                    libraryItem(
                      "Lagu Santai",
                      "Playlist • 80 lagu",
                      "assets/paradise.jpg",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // BOTTOM NAVBAR SPOTIFY
      bottomNavigationBar: const SpotifyBottomNav(selectedIndex: 2),
    );
  }

  // TOMBOL FILTER
  Widget filterButton(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(20),
      ),

      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 14),
      ),
    );
  }

  // ITEM KOLEKSI
  Widget libraryItem(String title, String subtitle, String image) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),

            child: Image.asset(image, width: 65, height: 65, fit: BoxFit.cover),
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
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white60, fontSize: 13),
                ),
              ],
            ),
          ),

          const Icon(Icons.more_vert, color: Colors.white54),
        ],
      ),
    );
  }
}
