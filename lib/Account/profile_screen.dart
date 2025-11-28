import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textGray = Colors.grey[600];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.transparent,
                    backgroundImage: const AssetImage(
                      'assets/images/profile_avatar.png',
                    ),
                  ),

                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Aaron Ramsdale',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'aaronramsdale@gmail.com',
                          style: TextStyle(color: textGray, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade100, width: 1.6),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                      child: Text(
                        'Personal Info',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[800],
                        ),
                      ),
                    ),

                    // --- List items ---
                    _settingsTile(
                      icon: Icons.person_outline,
                      title: 'Personal Data',
                      subtitle: null,
                      onTap: () {},
                    ),
                    _divider(),

                    _settingsTile(
                      icon: Icons.account_balance_wallet_outlined,
                      title: 'Payment Account',
                      subtitle: null,
                      onTap: () {},
                    ),
                    _divider(),

                    _settingsTile(
                      icon: Icons.lock_outline,
                      title: 'Account Security',
                      subtitle: null,
                      onTap: () {},
                    ),
                    _dottedDivider(),

                    // GENERAL HEADER
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                      child: Text(
                        'General',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[800],
                        ),
                      ),
                    ),

                    _settingsTile(
                      icon: Icons.language_outlined,
                      title: 'Language',
                      subtitle: null,
                      onTap: () {},
                    ),
                    _divider(),

                    _settingsTile(
                      icon: Icons.notifications_none,
                      title: 'Push Notification',
                      subtitle: null,
                      onTap: () {},
                    ),
                    _divider(),

                    // Clear Cache with trailing size
                    _settingsTile(
                      icon: Icons.delete_outline,
                      title: 'Clear Cache',
                      subtitle: '8.8 MB',
                      onTap: () {},
                    ),
                    _dottedDivider(),

                    // ABOUT HEADER
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                      child: Text(
                        'About',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[800],
                        ),
                      ),
                    ),

                    _settingsTile(
                      icon: Icons.help_outline,
                      title: 'Help Center',
                      subtitle: null,
                      onTap: () {},
                    ),
                    _divider(),

                    _settingsTile(
                      icon: Icons.privacy_tip_outlined,
                      title: 'Privacy & Policy',
                      subtitle: null,
                      onTap: () {},
                    ),
                    _divider(),

                    _settingsTile(
                      icon: Icons.info_outline,
                      title: 'About App',
                      subtitle: null,
                      onTap: () {},
                    ),
                    _divider(),

                    _settingsTile(
                      icon: Icons.rule_outlined,
                      title: 'Term & Condition',
                      subtitle: null,
                      onTap: () {},
                    ),

                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),

            const Spacer(),

            // ===== Bottom Navigation Bar (custom) =====
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _navItem(Icons.home_outlined, label: 'Home', onTap: () {}),
                  _navItem(
                    Icons.search_outlined,
                    label: 'Explore',
                    onTap: () {},
                  ),
                  // center floating like button
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 6,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.apartment, color: Colors.white),
                    ),
                  ),
                  _navItem(Icons.mail_outline, label: 'Messages', onTap: () {}),
                  _navItem(
                    Icons.person_outline,
                    label: 'Profile',
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // small helper to create setting rows
  Widget _settingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.black54, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: subtitle != null
          ? Text(subtitle, style: TextStyle(color: Colors.grey[600]))
          : null,
      trailing: const Icon(Icons.chevron_right, color: Colors.black54),
      onTap: onTap,
    );
  }

  Widget _divider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: Divider(height: 1, thickness: 0.6),
    );
  }

  Widget _dottedDivider() {
    // simple visual separator similar to dashed in screenshot
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        height: 12,
        alignment: Alignment.centerLeft,
        child: Row(
          children: List.generate(
            40,
            (i) => Container(
              width: 4,
              height: 1.2,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              color: Colors.grey.shade300,
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    IconData icon, {
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.grey[700]),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: Colors.grey[700], fontSize: 11)),
        ],
      ),
    );
  }
}
