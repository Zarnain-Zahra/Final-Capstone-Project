import 'package:flutter/material.dart';

class PropertyDetailScreen extends StatelessWidget {
  const PropertyDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            // Property Image
            SizedBox(
              height: 300,
              width: double.infinity,
              child: Image.asset(
                "assets/images/apartment.png",
                fit: BoxFit.cover,
              ),
            ),

            // Back + Favorite Buttons
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _circleBtn(Icons.arrow_back, () => Navigator.pop(context)),
                  Row(
                    children: [
                      _circleBtn(Icons.share, () {}),
                      const SizedBox(width: 10),
                      _circleBtn(Icons.favorite_border, () {}),
                    ],
                  ),
                ],
              ),
            ),

            // Main Sliding Content
            DraggableScrollableSheet(
              initialChildSize: 0.55,
              minChildSize: 0.55,
              maxChildSize: 0.95,
              builder: (context, scrollController) {
                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category + Rating
                        Row(
                          children: [
                            Text(
                              "Apartment",
                              style: TextStyle(
                                color: Colors.green.shade700,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Spacer(),
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 20,
                            ),
                            const SizedBox(width: 4),
                            const Text("4.5"),
                            const SizedBox(width: 2),
                            Text(
                              "(232 reviews)",
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // Title
                        const Text(
                          "Tony Stark's Dream Mansion",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),

                        // Address
                        Text(
                          "1355 6th Ave, New York, NY",
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                        const SizedBox(height: 16),

                        // Features Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: const [
                            _feature(icon: Icons.bed, title: "3 Beds"),
                            SizedBox(width: 16),
                            _feature(icon: Icons.bathtub, title: "1 Bath"),
                            SizedBox(width: 16),
                            _feature(
                              icon: Icons.square_foot,
                              title: "1,945 sqft",
                            ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Listing Agent
                        const Text(
                          "Listing Agent",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 12),

                        Row(
                          children: [
                            const CircleAvatar(
                              radius: 26,
                              backgroundImage: AssetImage(
                                "assets/images/emma.png",
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Emma Grace",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  "Partner",
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            _circleBtn(Icons.message, () {}),
                            const SizedBox(width: 10),
                            _circleBtn(Icons.call, () {}),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Overview
                        const Text(
                          "Overview",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit sed do eiusmod tempor "
                          "incididunt ut labore et dolore magna aliqua.",
                          style: TextStyle(color: Colors.grey[700]),
                        ),

                        const SizedBox(height: 24),

                        // GALLERY
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              "Gallery",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "See All",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        SizedBox(
                          height: 85,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              _smallImage("assets/images/p1.png"),
                              _smallImage("assets/images/p2.png"),
                              _smallImage("assets/images/p3.png"),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // LOCATION ON MAP
                        const Text(
                          "Location on Maps",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),

                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            "assets/images/p4.png",
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // FEATURES & AMENITIES
                        const Text(
                          "Features & Amenities",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Tabs Row
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _tabBtn("Interior", false),
                              _tabBtn("Exterior", false),
                              _tabBtn("Area & Lot", true),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Details List
                        _buildDetailRow("Status", "For Sale"),
                        _buildDetailRow("Living Area", "1,213 sqft"),
                        _buildDetailRow("Type", "Condo"),
                        _buildDetailRow("Year Build", "2000"),
                        _buildDetailRow("Lifestyles", "Beach"),

                        const SizedBox(height: 120),
                      ],
                    ),
                  ),
                );
              },
            ),

            // Bottom Price + Button
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      offset: Offset(0, -2),
                      blurRadius: 8,
                      color: Colors.black12,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Text(
                      "\$455,999",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const Text("/month", style: TextStyle(color: Colors.grey)),
                    const Spacer(),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Buy Now",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- Reusable Widgets ----------------

class _feature extends StatelessWidget {
  final IconData icon;
  final String title;
  const _feature({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.green),
        const SizedBox(width: 6),
        Text(title),
      ],
    );
  }
}

Widget _circleBtn(IconData icon, VoidCallback onTap) {
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [BoxShadow(blurRadius: 4, color: Colors.black12)],
      ),
      child: Icon(icon, size: 20, color: Colors.black),
    ),
  );
}

Widget _smallImage(String path) {
  return Container(
    margin: const EdgeInsets.only(right: 10),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(path, width: 100, height: 80, fit: BoxFit.cover),
    ),
  );
}

Widget _tabBtn(String text, bool active) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: active ? Colors.white : Colors.transparent,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      text,
      style: TextStyle(
        color: active ? Colors.green : Colors.grey,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}

Widget _buildDetailRow(String left, String right) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(left, style: TextStyle(color: Colors.grey[600])),
        Text(right, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    ),
  );
}
