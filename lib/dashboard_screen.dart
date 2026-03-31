import 'package:flutter/material.dart';
import 'add_material_screen.dart';
import 'my_material_screen.dart';
import 'supplier_profile_screen.dart'; // Import SupplierProfileScreen

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  void _onTabTapped(int index) {
    if (index == 1) {
      // Navigate to MyMaterialsScreen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const MyMaterialsScreen()),
      );
    } else if (index == 2) {
      // Navigate to SupplierProfileScreen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SupplierProfileScreen()),
      );
    } else {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Supplier Dashboard"), backgroundColor: const Color(0xFF000000)),
      body: _currentIndex == 0 
          ? _buildHomeContent() 
          : const Center(child: Text("Home Content Placeholder")),

      // Floating Action Button to Add Material
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF01FAFD),
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AddMaterialScreen()),
        ),
        child: const Icon(Icons.add, color: Colors.black),
      ),

      // BOTTOM NAVIGATION BAR
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.white.withOpacity(0.1), width: 1),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _onTabTapped, 
          backgroundColor: Colors.black,
          selectedItemColor: const Color(0xFF01FAFD),
          unselectedItemColor: Colors.white,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.inventory_2), label: 'Materials'),
            BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeContent() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Hello, Apex Suppliers", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
            const Text("Here is your inventory overview for today.", style: TextStyle(fontSize: 16, color: Color(0xFF9CA3AF))),
            const SizedBox(height: 22),

            Row(
              children: [
                _buildStatCard("Total Materials", "45", Icons.layers),
                const SizedBox(width: 16),
                _buildStatCard("Avg Rating", "4.8 /5", Icons.star),
              ],
            ),

            const SizedBox(height: 38),
            const Text("Quick Actions", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 16),

            // Clicking this button now navigates to AddMaterialScreen
            _buildActionButton(
              title: "Add New Material",
              subtitle: "Update catalog with new items",
              icon: Icons.add_circle,
              isCyan: true,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddMaterialScreen()),
              ),
            ),

            const SizedBox(height: 8),

            _buildActionButton(
              title: "View My Materials",
              subtitle: "Edit stock and pricing",
              icon: Icons.inventory_2,
              isCyan: false,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MyMaterialsScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.black, // Match background
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white24, width: 1), // Width 2 light grey border
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: const Color(0xFF01FAFD), size: 32),
            const SizedBox(height: 16),
            Text(label, style: const TextStyle(color: Color(0xFF9CA3AF))),
            Text(value, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({required String title, required String subtitle, required IconData icon, required bool isCyan, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isCyan ? const Color(0xFF01FAFD) : Colors.black, // Match background for non-cyan
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white24, width: 1), // Width 1 light grey border
        ),
        child: Row(
          children: [
            Icon(icon, color: isCyan ? Colors.black : Colors.white, size: 40),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isCyan ? Colors.black : Colors.white)),
                  Text(subtitle, style: TextStyle(color: isCyan ? Colors.black.withOpacity(0.7) : const Color(0xFF9CA3AF))),
                ],
              ),
            ),
            Icon(Icons.arrow_forward, color: isCyan ? Colors.black : const Color(0xFF9CA3AF)),
          ],
        ),
      ),
    );
  }
}