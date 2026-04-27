import 'package:flutter/material.dart';
import 'add_material_screen.dart';
import 'my_material_screen.dart'; // Ensure this matches your filename
import 'supplier_profile_screen.dart';
import 'notification_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  bool _hasNewNotification = true;

  void _onTabTapped(int index) {
    if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MyMaterialsScreen()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const SupplierProfileScreen()),
      );
    } else {
      setState(() => _currentIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color backgroundDark = Colors.black;
    const Color primaryTeal = Color(0xFF01FAFD);

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        title: const Text("Supplier Dashboard", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: backgroundDark,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () {
                setState(() => _hasNewNotification = false);
                Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationScreen()));
              },
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: backgroundDark,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white24, width: 1),
                    ),
                    child: const Icon(Icons.notifications_none_rounded, color: Colors.white, size: 22),
                  ),
                  if (_hasNewNotification)
                    Positioned(
                      top: 10, right: 10,
                      child: Container(
                        width: 10, height: 10,
                        decoration: BoxDecoration(
                          color: primaryTeal,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.black, width: 1.5),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: _buildHomeContent(),
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryTeal,
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AddMaterialScreen())),
        child: const Icon(Icons.add, color: Colors.black),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        backgroundColor: backgroundDark,
        selectedItemColor: primaryTeal,
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.inventory_2_outlined), label: 'Material'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Hello, Apex Suppliers", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
          const Text("Here is your inventory overview for today.", style: TextStyle(fontSize: 16, color: Color(0xFF9CA3AF))),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildStatCard("Total Materials", "45", Icons.layers),
              const SizedBox(width: 16),
              _buildStatCard("Avg Rating", "4.8 /5", Icons.star),
            ],
          ),
          const SizedBox(height: 32),
          const Text("Quick Actions", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 16),
          _buildActionButton(
            title: "Add New Material",
            subtitle: "Update catalog with new items",
            icon: Icons.add_circle,
            isCyan: true,
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AddMaterialScreen())),
          ),
          const SizedBox(height: 12),
          _buildActionButton(
            title: "View My Materials",
            subtitle: "Edit stock and pricing",
            icon: Icons.inventory_2,
            isCyan: false,
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MyMaterialsScreen())),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white24, width: 1),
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
          color: isCyan ? const Color(0xFF01FAFD) : Colors.black,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isCyan ? Colors.transparent : Colors.white24, width: 1),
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