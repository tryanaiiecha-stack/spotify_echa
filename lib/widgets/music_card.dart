import 'package:flutter/material.dart';

class MusicCard extends StatelessWidget {

  final String title;
  final IconData icon;
  final bool large;

  const MusicCard({
    super.key,
    required this.title,
    required this.icon,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      height: large ? 70 : 60,

      margin: const EdgeInsets.only(bottom: 10),

      decoration: BoxDecoration(
        color: Colors.grey.shade900,
        borderRadius: BorderRadius.circular(8),
      ),

      child: Row(

        children: [

          Container(
            width: large ? 70 : 50,

            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                bottomLeft: Radius.circular(8),
              ),
            ),

            child: Icon(
              icon,
              color: Colors.white,
              size: 30,
            ),
          ),


          const SizedBox(width: 12),


          Expanded(
            child: Text(
              title,

              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

        ],
      ),
    );
  }
}