import 'package:flutter/material.dart';

class AddMaterialScreen extends StatelessWidget {
  const AddMaterialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color backgroundDark = Color(0xFF0D0D0D); // Same as Signup
    const Color primaryTeal = Color(0xFF00E5CC); // Same focus color as Signup
    const Color cardBg = Color(0xFF1A1A1A); // Same inner bg as Signup
    final Color borderColor = Colors.grey.shade800.withValues(alpha: 0.5);

    return Scaffold(
      backgroundColor: backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            // Custom Header Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text("Cancel",
                        style: TextStyle(color: primaryTeal, fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                  const Text("Add New Material",
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 50),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                "Enter the details for the new material you wish to list on RateBridge. All fields marked with * are required.",
                style: TextStyle(color: Color(0xFF7A8D8D), fontSize: 14, height: 1.5),
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Upload Area - Card style
                    _buildUploadCard(borderColor, cardBg),

                    const SizedBox(height: 24),
                    
                    _fieldLabel("Material Name *"),
                    _buildPillInput("e.g. Portland Cement Type I", Icons.list_alt_outlined, cardBg, borderColor, primaryTeal),

                    _fieldLabel("Category *"),
                    _buildPillDropdown("Select category", Icons.category_outlined, cardBg, borderColor),

                    _fieldLabel("City *"),
                    _buildPillInput("Enter city location", Icons.location_on_outlined, cardBg, borderColor, primaryTeal),

                    // Price and Unit Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _fieldLabel("Unit Price *"),
                              _buildPillInput("Rs 0.00", Icons.payments_outlined, cardBg, borderColor, primaryTeal),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _fieldLabel("Unit *"),
                              _buildPillDropdown("Pcs", null, cardBg, borderColor),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // Bottom Submit Button
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF01FAFD),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                    elevation: 0,
                  ),
                  onPressed: () {},
                  child: const Text("Add Material   →",
                      style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fieldLabel(String label) => Padding(
    padding: const EdgeInsets.only(top: 16, bottom: 8),
    child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
  );

  Widget _buildUploadCard(Color borderColor, Color fill) {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.add_a_photo_outlined, color: Colors.grey, size: 40),
          SizedBox(height: 12),
          Text("Upload Material Image",
              style: TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildPillInput(String hint, IconData? icon, Color fill, Color border, Color focusColor) {
    return TextField(
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white30),
        prefixIcon: icon != null ? Icon(icon, color: Colors.grey, size: 20) : null,
        filled: true,
        fillColor: fill,
        contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: BorderSide(color: border, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: BorderSide(color: focusColor, width: 1),
        ),
      ),
    );
  }

  Widget _buildPillDropdown(String text, IconData? icon, Color fill, Color border) {
    return Container(
      height: 60, // Adjusted height
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: border, width: 1),
      ),
      child: Row(
        children: [
          if (icon != null) Icon(icon, color: Colors.grey, size: 20),
          if (icon != null) const SizedBox(width: 12),
          Text(text, style: const TextStyle(color: Colors.white30, fontSize: 14)),
          const Spacer(),
          const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey, size: 20),
        ],
      ),
    );
  }
}