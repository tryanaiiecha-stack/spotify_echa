import 'package:flutter/material.dart';


class CustomTextField extends StatelessWidget {

  final String hint;
  final bool obscure;

  const CustomTextField({
    super.key,
    required this.hint,
    required this.obscure,
  });


  @override
  Widget build(BuildContext context) {

    return TextField(

      obscureText: obscure,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(

        hintText: hint,

        hintStyle: const TextStyle(
          color: Colors.white38,
        ),

        filled: true,
        fillColor: Colors.grey.shade800,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide.none,
        ),

      ),
    );
  }
}