import 'package:flutter/material.dart';

import '../widgets/social_button.dart';
import '../widgets/custom_textfield.dart';
import '../utils/colors.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 370,
            padding: const EdgeInsets.all(25),

            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black54,
                  blurRadius: 20,
                ),
              ],
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                // Logo
                const Icon(
                  Icons.music_note,
                  color: Colors.white,
                  size: 55,
                ),

                const SizedBox(height: 10),

                // Judul
                const Text(
                  "Log in to Spotify",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                // Google
                const SocialButton(
                  text: "Continue with Google",
                  icon: Icons.g_mobiledata,
                ),

                const SizedBox(height: 10),

                // Facebook
                const SocialButton(
                  text: "Continue with Facebook",
                  icon: Icons.facebook,
                ),

                const SizedBox(height: 10),

                // Apple
                const SocialButton(
                  text: "Continue with Apple",
                  icon: Icons.apple,
                ),

                const SizedBox(height: 20),

                // Email
                const CustomTextField(
                  hint: "Email or username",
                  obscure: false,
                ),

                const SizedBox(height: 15),

                // Password
                const CustomTextField(
                  hint: "Password",
                  obscure: true,
                ),

                // Remember me
                Row(
                  children: [
                    Checkbox(
                      value: rememberMe,
                      activeColor: AppColors.spotifyGreen,
                      onChanged: (value) {
                        setState(() {
                          rememberMe = value!;
                        });
                      },
                    ),

                    const Text(
                      "Remember me",
                      style: TextStyle(
                        color: AppColors.textGrey,
                      ),
                    ),
                  ],
                ),

                // Tombol Login
                SizedBox(
                  width: double.infinity,
                  height: 48,

                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.spotifyGreen,
                      shape: const StadiumBorder(),
                    ),

                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomePage(),
                        ),
                      );
                    },

                    child: const Text(
                      "Log In",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Forgot Password
                TextButton(
                  onPressed: () {},

                  child: const Text(
                    "Forgot password?",
                    style: TextStyle(
                      color: Colors.white70,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),

                const Divider(
                  color: Colors.white24,
                ),

                const Text(
                  "Don't have an account?",
                  style: TextStyle(
                    color: Colors.white54,
                  ),
                ),

                // Sign Up
                TextButton(
                  onPressed: () {},

                  child: const Text(
                    "Sign up for Spotify",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}