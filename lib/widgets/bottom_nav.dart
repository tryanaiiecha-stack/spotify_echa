import 'package:flutter/material.dart';

import '../pages/home_page.dart';
import '../pages/library_page.dart';

class SpotifyBottomNav extends StatelessWidget {
  final int selectedIndex;

  const SpotifyBottomNav({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: Colors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // HOME
          navItem(
            context,
            Icons.home_filled,
            "Home",
            selectedIndex == 0,
            const HomePage(),
          ),

          // CARI
          navItem(
            context,
            Icons.search,
            "Cari",
            selectedIndex == 1,
            const HomePage(),
          ),

          // KOLEKSI KAMU
          navItem(
            context,
            Icons.library_music,
            "Koleksi Kamu",
            selectedIndex == 2,
            const LibraryPage(),
          ),

          // PREMIUM
          navItem(
            context,
            Icons.workspace_premium,
            "Premium",
            selectedIndex == 3,
            const HomePage(),
          ),

          // BUAT
          navItem(
            context,
            Icons.add,
            "Buat",
            selectedIndex == 4,
            const HomePage(),
          ),
        ],
      ),
    );
  }

  Widget navItem(
    BuildContext context,
    IconData icon,
    String text,
    bool active,
    Widget page,
  ) {
    return InkWell(
      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },

      borderRadius: BorderRadius.circular(10),

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Icon(icon, color: active ? Colors.white : Colors.white60, size: 26),

            const SizedBox(height: 4),

            Text(
              text,
              style: TextStyle(
                color: active ? Colors.white : Colors.white60,
                fontSize: 11,
                fontWeight: active ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
