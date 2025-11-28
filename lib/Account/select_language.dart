import 'package:flutter/material.dart';

class LanguageSelectionPage extends StatelessWidget {
  final List<String> suggested = [
    "English (US)",
    "English (UK)",
    "Bahasa Indonesia",
  ];

  final List<String> others = [
    "Spanish",
    "French",
    "Arabic",
    "Russian",
    "Chinese",
    "Bengali",
  ];

  final String selectedLanguage = "English (US)";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text("Language", style: TextStyle(color: Colors.black)),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Suggested Languages
            _buildSection(
              title: "Suggested Languages",
              languages: suggested,
              selected: selectedLanguage,
            ),

            SizedBox(height: 20),

            // Other Languages
            _buildSection(
              title: "Others Languages",
              languages: others,
              selected: selectedLanguage,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<String> languages,
    required String selected,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            alignment: Alignment.centerLeft,
            child: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),
          ),
          Divider(height: 1),
          ...languages.map((lang) {
            final bool isSelected = lang == selected;
            return Column(
              children: [
                ListTile(
                  title: Text(lang),
                  trailing: isSelected
                      ? Icon(Icons.check_circle, color: Colors.green, size: 22)
                      : null,
                  onTap: () {},
                ),
                if (lang != languages.last) Divider(height: 1),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }
}
