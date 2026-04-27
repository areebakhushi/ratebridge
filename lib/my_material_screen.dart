import 'package:flutter/material.dart';
import 'feedback_screen.dart';
import 'edit_screen.dart';
import 'supplier_profile_screen.dart';
import 'dashboard_screen.dart';
import 'add_material_screen.dart';

class MyMaterialsScreen extends StatefulWidget {
  const MyMaterialsScreen({super.key});

  @override
  State<MyMaterialsScreen> createState() => _MyMaterialsScreenState();
}

class _MyMaterialsScreenState extends State<MyMaterialsScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> _allMaterials = [
    {
      "title": "Ordinary Portland Cement (OPC)",
      "loc": "Karachi, PK",
      "rating": "4.5",
      "reviews": "128",
      "price": "Rs 1,250",
      "unit": "bag",
      "img": 'assets/cement_bag.png',
      "category": "Cement",
    },
    {
      "title": "TMT Steel Bars (Grade 500)",
      "loc": "Lahore, PK",
      "rating": "4.8",
      "reviews": "204",
      "price": "Rs 265,000",
      "unit": "ton",
      "img": 'assets/steel_bars.png',
      "category": "Steel",
    },
    {
      "title": "Red Clay Bricks",
      "loc": "Islamabad, PK",
      "rating": "4.2",
      "reviews": "85",
      "price": "Rs 18",
      "unit": "unit",
      "img": 'assets/bricks.png',
      "category": "Bricks",
    },
    {
      "title": "River Sand (Fine Quality)",
      "loc": "Rawalpindi, PK",
      "rating": "4.6",
      "reviews": "156",
      "price": "Rs 12,000",
      "unit": "truck",
      "img": 'assets/sand.png',
      "category": "Sand & Aggregate",
    },
    {
      "title": "Copper Wiring (Premium)",
      "loc": "Multan, PK",
      "rating": "4.9",
      "reviews": "92",
      "price": "Rs 4,500",
      "unit": "coil",
      "img": 'assets/copper.png',
      "category": "Electrical",
    },
    {
      "title": "I-Beam Structural Steel",
      "loc": "Faisalabad, PK",
      "rating": "4.7",
      "reviews": "110",
      "price": "Rs 310,000",
      "unit": "ton",
      "img": 'assets/steel_bars.png',
      "category": "Steel",
    },
    {
      "title": "Gravel (Crushed Stone)",
      "loc": "Peshawar, PK",
      "rating": "4.4",
      "reviews": "78",
      "price": "Rs 8,500",
      "unit": "ton",
      "img": 'assets/bricks.png',
      "category": "Sand & Aggregate",
    },
  ];

  late List<Map<String, String>> _filteredMaterials;

  @override
  void initState() {
    super.initState();
    _filteredMaterials = List.from(_allMaterials);
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final q = _searchController.text.toLowerCase();
    setState(() {
      _filteredMaterials = _allMaterials
          .where((m) =>
      m["title"]!.toLowerCase().contains(q) ||
          m["loc"]!.toLowerCase().contains(q) ||
          m["category"]!.toLowerCase().contains(q))
          .toList();
    });
  }

  void _showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A1A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(32),
        ),
        title: const Text(
          "Delete Material",
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        content: const Text(
          "Are you sure you want to delete this material listing? This action cannot be undone.",
          style: TextStyle(color: Colors.white54, fontSize: 14, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("Cancel",
                style: TextStyle(color: Colors.white30, fontSize: 15)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              final titleToRemove = _filteredMaterials[index]["title"];
              setState(() {
                _allMaterials
                    .removeWhere((e) => e["title"] == titleToRemove);
                _filteredMaterials.removeAt(index);
              });
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Material deleted successfully"),
                  backgroundColor: Colors.redAccent,
                ),
              );
            },
            child: const Text("Delete",
                style:
                TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color backgroundDark = Color(0xFF0D0D0D);

    return Scaffold(
      backgroundColor: backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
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
                  _buildCircleIcon(
                    Icons.add,
                    isTeal: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const AddMaterialScreen()),
                      ).then((_) => setState(() {}));
                    },
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                height: 55,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: Colors.white24, width: 1),
                ),
                child: TextField(
                  controller: _searchController,
                  style:
                  const TextStyle(color: Colors.white, fontSize: 15),
                  decoration: const InputDecoration(
                    hintText: "Search materials...",
                    hintStyle: TextStyle(
                        color: Colors.white30, fontSize: 14),
                    prefixIcon: Icon(Icons.search_rounded,
                        color: Colors.white30, size: 20),
                    border: InputBorder.none,
                    contentPadding:
                    EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: _filteredMaterials.isEmpty
                  ? const Center(child: Text("No materials found", style: TextStyle(color: Colors.white54)))
                  : ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics()),
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                itemCount: _filteredMaterials.length,
                itemBuilder: (context, index) {
                  final m = _filteredMaterials[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: _buildMaterialCard(context, index, m),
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

  Widget _buildMaterialCard(
      BuildContext context, int index, Map<String, String> m) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white24, width: 1),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  m["img"]!,
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 90,
                    height: 90,
                    color: Colors.grey[900],
                    child: const Icon(Icons.image_not_supported, color: Colors.white24),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(m["title"]!, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(Icons.location_on, color: Colors.white54, size: 14),
                        Text(" ${m["loc"]}", style: const TextStyle(color: Colors.white54, fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 14),
                        Text(" ${m["rating"]} (${m["reviews"]})", style: const TextStyle(color: Colors.white54, fontSize: 13)),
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
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(text: m["price"]!, style: const TextStyle(color: Color(0xFF01FAFD), fontSize: 18, fontWeight: FontWeight.bold)),
                    TextSpan(text: " / ${m["unit"]}", style: const TextStyle(color: Colors.white54, fontSize: 14)),
                  ],
                ),
              ),
              Row(
                children: [
                  _buildActionIcon(Icons.chat_bubble_outline, onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const FeedbackScreen()));
                  }),
                  const SizedBox(width: 10),
                  _buildActionIcon(Icons.edit_outlined, onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditMaterialScreen(
                          materialName: m["title"]!,
                          category: m["category"]!,
                          city: m["loc"]!.split(",").first,
                          unitPrice: m["price"]!
                              .replaceAll("Rs ", "")
                              .replaceAll(",", ""),
                          unit: m["unit"]!,
                        ),
                      ),
                    ).then((_) => setState(() {}));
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
          color: Colors.black,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white24, width: 1),
        ),
        child: Icon(icon, color: Colors.white70, size: 18),
      ),
    );
  }

  Widget _buildCircleIcon(IconData icon, {bool isTeal = false, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isTeal ? const Color(0xFF01FAFD).withValues(alpha: 0.1) : Colors.black,
          shape: BoxShape.circle,
          border: isTeal ? null : Border.all(color: Colors.white24, width: 1),
        ),
        child: Icon(icon, color: isTeal ? const Color(0xFF01FAFD) : Colors.white, size: 22),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white.withValues(alpha: 0.1), width: 1)),
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: const Color(0xFF01FAFD),
        unselectedItemColor: Colors.white,
        currentIndex: 1,
        showUnselectedLabels: true,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const DashboardScreen()));
          } else if (index == 2) {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const SupplierProfileScreen()));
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
