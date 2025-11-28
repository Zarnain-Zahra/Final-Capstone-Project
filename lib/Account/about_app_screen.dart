import 'package:flutter/material.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.grey.shade200,
                    child: Icon(Icons.arrow_back, color: Colors.black),
                  ),
                  const Spacer(),
                  const Text(
                    "About App",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🌲 Logo + Version
            Center(
              child: Column(
                children: [
                  Image.asset(
                    "assets/images/my_image.png", // <-- Your logo here
                    height: 70,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Luxeyline v1.53.0",
                    style: TextStyle(color: Colors.black54, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // 📌 Options List
            Expanded(
              child: ListView(
                children: const [
                  SettingTile(title: "Developer"),
                  SettingTile(title: "Partner"),
                  SettingTile(title: "Accessibility"),
                  SettingTile(title: "Terms of Use"),
                  SettingTile(title: "Feedback"),
                  SettingTile(title: "Rate us"),
                  SettingTile(title: "Visit Our Website"),
                  SettingTile(title: "Follow us On Social Media"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 📍 Reusable List Tile Widget
class SettingTile extends StatelessWidget {
  final String title;

  const SettingTile({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(fontSize: 15, color: Colors.black87),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.black54,
      ),
      onTap: () {},
    );
  }
}
