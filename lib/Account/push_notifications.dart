import 'package:flutter/material.dart';

class PushNotificationScreen extends StatefulWidget {
  const PushNotificationScreen({super.key});

  @override
  State<PushNotificationScreen> createState() => _PushNotificationScreenState();
}

class _PushNotificationScreenState extends State<PushNotificationScreen> {
  bool mainNoti = true;
  bool sound = false;
  bool vibrate = false;
  bool offers = false;
  bool payments = false;
  bool cashback = false;
  bool updates = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                const Spacer(),
                const Text(
                  "Notifications",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Spacer(flex: 2),
              ],
            ),

            const SizedBox(height: 10),

            // Section Title
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Push Notifications",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Entire area scrollable
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _switchTile(
                    "Notifications",
                    mainNoti,
                    (value) => setState(() => mainNoti = value),
                  ),
                  _switchTile(
                    "Sound",
                    sound,
                    (value) => setState(() => sound = value),
                  ),
                  _switchTile(
                    "Vibrate",
                    vibrate,
                    (value) => setState(() => vibrate = value),
                  ),
                  _switchTile(
                    "Special Offers",
                    offers,
                    (value) => setState(() => offers = value),
                  ),
                  _switchTile(
                    "Payments",
                    payments,
                    (value) => setState(() => payments = value),
                  ),
                  _switchTile(
                    "Cashback",
                    cashback,
                    (value) => setState(() => cashback = value),
                  ),
                  _switchTile(
                    "App Updates",
                    updates,
                    (value) => setState(() => updates = value),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _switchTile(String title, bool value, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        title: Text(title, style: const TextStyle(fontSize: 16)),
        value: value,
        activeColor: Colors.green,
        onChanged: onChanged,
      ),
    );
  }
}
