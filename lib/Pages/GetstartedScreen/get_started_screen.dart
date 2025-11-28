import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 60),
              Image.network(
                'assets/images/my_image.png',
                width: 150,
                height: 150,
              ),
              SizedBox(height: 20),
              Text(
                "Get Started",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 5),

              // ===== Subtitle =====
              Text(
                "Welcome! Let's dive in into account.",
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
              ),

              const SizedBox(height: 40),

              // ===== Google Button =====
              _socialButton(
                iconPath: 'assets/images/google.png',
                text: "Sign in with Google",
              ),
              const SizedBox(height: 10),
              // ===== Apple Button =====
              _socialButton(
                iconPath: 'assets/images/apple-logo.png',
                text: "Sign in with Apple",
              ),

              const SizedBox(height: 10),
              // ===== Facebook Button =====
              _socialButton(
                iconPath: 'assets/images/facebook-logo.png',
                text: "Sign in with Facebook",
              ),

              const SizedBox(height: 30),

              // ===== Divider with text =====
              Row(
                children: [
                  Expanded(child: Divider(thickness: 1)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      "Or continue with",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                  Expanded(child: Divider(thickness: 1)),
                ],
              ),

              const SizedBox(height: 30),

              // ===== Green Email Button =====
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  width: double.infinity,
                  height: 55,
                  decoration: BoxDecoration(
                    color: Color(0xFF108244),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      "Sign in with Email",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // ===== Bottom Sign Up =====
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: TextStyle(color: Colors.grey),
                  ),
                  Text(
                    "Sign Up",
                    style: TextStyle(
                      color: Color(0xFF108244),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Widget for Social Buttons
  Widget _socialButton({required String iconPath, required String text}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Image.network(iconPath, height: 22),
            Spacer(flex: 2),
            Center(
              child: Text(
                text,
                style: GoogleFonts.poppins(fontSize: 15, color: Colors.black87),
              ),
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
