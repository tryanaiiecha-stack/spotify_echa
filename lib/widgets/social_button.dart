import 'package:flutter/material.dart';
import '../utils/colors.dart';

class SocialButton extends StatelessWidget {

  final String text;
  final IconData icon;

  const SocialButton({
    super.key,
    required this.text,
    required this.icon,
  });


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 42,

      child: OutlinedButton.icon(

        style: OutlinedButton.styleFrom(
          side: const BorderSide(
            color: AppColors.border,
          ),
          shape: const StadiumBorder(),
        ),

        onPressed: () {},

        icon: Icon(
          icon,
          color: Colors.white,
        ),

        label: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}