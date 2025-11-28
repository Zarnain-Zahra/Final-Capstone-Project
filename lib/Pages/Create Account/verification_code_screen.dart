import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class VerificationCodeScreen extends StatelessWidget {
  const VerificationCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== Back Button =====
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back, size: 24),
              ),

              const SizedBox(height: 10),

              // ===== Title =====
              Text(
                "Enter Verification Code",
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 5),

              // ===== Subtitle =====
              Text(
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13),
              ),

              const SizedBox(height: 40),

              // ===== OTP Fields =====
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _otpBox(isActive: true),
                  _otpBox(),
                  _otpBox(),
                  _otpBox(),
                ],
              ),

              const SizedBox(height: 20),

              // ===== Timer Text =====
              Center(
                child: Text(
                  "You can resend the code in 56 seconds",
                  style: GoogleFonts.poppins(color: Colors.grey),
                ),
              ),

              const SizedBox(height: 5),

              // ===== Resend Code =====
              Center(
                child: Text(
                  "Resend Code",
                  style: GoogleFonts.poppins(
                    color: Color(0xFF108244),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const Spacer(),

              // ↓ Bottom space so numeric keyboard look matches screenshot
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  // OTP BOX WIDGET
  Widget _otpBox({bool isActive = false}) {
    return Container(
      height: 60,
      width: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive ? Color(0xFF108244) : Colors.grey.shade400,
          width: isActive ? 2 : 1,
        ),
      ),
      child: Text(
        "",
        style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
      ),
    );
  }
}
