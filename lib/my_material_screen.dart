import 'package:flutter/material.dart';
import 'feedback_screen.dart'; // Import FeedbackScreen
import 'edit_screen.dart'; // Import EditMaterialScreen
import 'supplier_profile_screen.dart'; // Import SupplierProfileScreen

class MyMaterialsScreen extends StatefulWidget {
  const MyMaterialsScreen({super.key});

  @override
  State<MyMaterialsScreen> createState() => _MyMaterialsScreenState();
}

class _MyMaterialsScreenState extends State<MyMaterialsScreen> {
  // Material data list moved to state to allow deletion
  final List<Map<String, String>> _materials = [
    {
      "title": "Ordinary Portland Cement (OPC)",
      "loc": "Karachi, PK",
      "rating": "4.5 (128)",
      "price": "Rs 1,250",
      "unit": "bag",
      "img": 'assets/cement_bags.png',
    },
    {
      "title": "TMT Steel Bars (Grade 500)",
      "loc": "Lahore, PK",
      "rating": "4.8 (204)",
      "price": "Rs 265,000",
      "unit": "ton",
      "img": 'assets/steel_bars.png',
    },
    {
      "title": "Red Clay Bricks",
      "loc": "Islamabad, PK",
      "rating": "4.2 (85)",
      "price": "Rs 18",
      "unit": "unit",
      "img": 'assets/bricks.png',
    },
  ];

  void _showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF000000),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Colors.white24, width: 1),
          ),
          title: const Text("Delete Material", style: TextStyle(color: Colors.white)),
          content: const Text("Are you sure you want to delete this material listing?",
              style: TextStyle(color: Colors.white70)),
          actions: [
            TextButton(
              child: const Text("Cancel", style: TextStyle(color: Colors.white54)),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text("Delete", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              onPressed: () {
                setState(() {
                  _materials.removeAt(index);
                });
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Material deleted successfully"), backgroundColor: Colors.redAccent),
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000), // Pure black background
      body: SafeArea(
        child: Column(
          children: [
            // 1. TOP HEADER SECTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "My Materials",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  _buildCircleIcon(Icons.add, isTeal: true, onTap: () {
                    // This could navigate to AddMaterialScreen if needed
                  }),
                ],
              ),
            ),

            // 2. SEARCH BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      height: 55,
                      decoration: BoxDecoration(
                        color: const Color(0xFF000000), // Match background
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.white24, width: 1), // Width 1 grey border
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Colors.white54),
                          SizedBox(width: 10),
                          Text(
                            "Search by name or city...",
                            style: TextStyle(color: Colors.white54),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Icon(Icons.tune, color: Colors.white70),
                ],
              ),
            ),

            // 3. MATERIALS LIST
            Expanded(
              child: _materials.isEmpty
                  ? const Center(child: Text("No materials found", style: TextStyle(color: Colors.white54)))
                  : ListView.builder(
                      padding: const EdgeInsets.all(20),
                      itemCount: _materials.length,
                      itemBuilder: (context, index) {
                        final material = _materials[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: _buildMaterialCard(
                            context,
                            index,
                            material["title"]!,
                            material["loc"]!,
                            material["rating"]!,
                            material["price"]!,
                            material["unit"]!,
                            material["img"]!,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  // Helper Widget for the Material Cards
  Widget _buildMaterialCard(BuildContext context, int index, String title, String loc, String rating, String price, String unit, String img) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF000000), // Match background
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white24, width: 1), // Width 1 grey border
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Material Image
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(img, width: 90, height: 90, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Container(width: 90, height: 90, color: Colors.grey[900], child: const Icon(Icons.image_not_supported, color: Colors.white24))),
              ),
              const SizedBox(width: 15),
              // Text Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.white54, size: 14),
                        Text(" $loc", style: const TextStyle(color: Colors.white54, fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 14),
                        Text(" $rating", style: const TextStyle(color: Colors.white54, fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Price
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(text: price, style: const TextStyle(color: Color(0xFF20EBE8), fontSize: 18, fontWeight: FontWeight.bold)),
                    TextSpan(text: " / $unit", style: const TextStyle(color: Colors.white54, fontSize: 14)),
                  ],
                ),
              ),
              // Action Buttons
              Row(
                children: [
                  _buildActionIcon(Icons.chat_bubble_outline, onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const FeedbackScreen()),
                    );
                  }),
                  const SizedBox(width: 10),
                  _buildActionIcon(Icons.edit_outlined, onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const EditMaterialScreen()),
                    );
                  }),
                  const SizedBox(width: 10),
                  _buildActionIcon(Icons.delete_outline, onTap: () => _showDeleteDialog(index)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionIcon(IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF000000), // Match background
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white24, width: 1), // Width 1 grey border
        ),
        child: Icon(icon, color: Colors.white70, size: 20),
      ),
    );
  }

  Widget _buildCircleIcon(IconData icon, {bool isTeal = false, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isTeal ? const Color(0xFF20EBE8).withOpacity(0.1) : const Color(0xFF000000),
          shape: BoxShape.circle,
          border: isTeal ? null : Border.all(color: Colors.white24, width: 1),
        ),
        child: Icon(icon, color: isTeal ? const Color(0xFF20EBE8) : Colors.white, size: 24),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.white.withOpacity(0.1), width: 1),
        ),
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: const Color(0xFF01FAFD), // Selected tab color to White
        unselectedItemColor: Colors.white,
        currentIndex: 1, // "Materials" is active
        showUnselectedLabels: true,
        onTap: (index) {
          if (index == 0) {
            Navigator.pop(context); // Go back to Supplier Dashboard
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const SupplierProfileScreen()),
            );
          }
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.inventory_2), label: 'Materials'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
