import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: _bottomNav(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== Header =====
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Chicago, New York",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "Change Location",
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ===== Search Bar =====
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.search),
                    hintText: "Search apart, hotel, etc.",
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // ===== Category Tabs =====
              SizedBox(
                height: 36,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _chip("Popular", true),
                    _chip("House", false),
                    _chip("Apartment", false),
                    _chip("Villa", false),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ===== Featured Property =====
              _sectionHeader("Featured Property"),
              const SizedBox(height: 10),
              SizedBox(
                height: 240,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _propertyCard(
                      title: "The Lakefront Estate",
                      location: "Chicago",
                      price: "1,320.00",
                      assestPath: "assets/images/lakefront.png",
                    ),
                    _propertyCard(
                      title: "The Green Villa",
                      location: "New York",
                      price: "1,820.00",
                      assestPath: 'assets/images/emerald.png',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ===== Recommendation =====
              _sectionHeader("Our Recommendation"),
              const SizedBox(height: 10),
              _horizontalCard(
                title: "Boulevard Hotel",
                location: "LA, United States",
                price: "1,320.00",
                assestPath: 'assets/images/boulevard.png',
              ),
              const SizedBox(height: 20),

              // ===== News =====
              _sectionHeader("Latest Property News"),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _newsCard(
                      title: "Spectacular home capturing natural sunlight",
                      assestPath: "assets/images/incredible.png",
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _newsCard(
                      title: "Talladega home feels like tree house",
                      assestPath: "assets/images/oldlabour.png",
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- Widgets ----------

  Widget _chip(String text, bool active) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        color: active ? Colors.green : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          color: active ? Colors.white : Colors.black87,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text("See All", style: TextStyle(color: Colors.green.shade600)),
      ],
    );
  }

  Widget _propertyCard({
    required String title,
    required String location,
    required String price,
    required String assestPath,
  }) {
    return Container(
      width: 260,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              assestPath,
              height: 150,
              width: 260,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(location, style: TextStyle(color: Colors.grey[600])),
          const SizedBox(height: 5),
          Text(
            "\$$price",
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget _horizontalCard({
    required String title,
    required String location,
    required String price,
    required String assestPath,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              assestPath,
              height: 90,
              width: 90,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[600])),
                const SizedBox(height: 5),
                Text(
                  "\$$price",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.favorite_border, color: Colors.red),
        ],
      ),
    );
  }

  Widget _newsCard({required String title, required String assestPath}) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(assestPath, height: 120, fit: BoxFit.cover),
        ),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _bottomNav() {
    return BottomNavigationBar(
      currentIndex: 0,
      selectedItemColor: Colors.green,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: "Saved"),
        BottomNavigationBarItem(icon: Icon(Icons.message), label: "Message"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
      ],
    );
  }
}
