import 'package:flutter/material.dart';

class EditMaterialScreen extends StatelessWidget {
  const EditMaterialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Define the custom theme colors based on the design
    const Color backgroundDark = Color(0xFF000000);
    const Color primaryCyan = Color(0xFF27E7E1);
    const Color fieldBg = Color(0xFF000000); // Inner bg same as screen
    const Color borderColor = Colors.white24; // Width 1 grey border

    return Scaffold(
      backgroundColor: backgroundDark,
      appBar: AppBar(
        backgroundColor: backgroundDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Edit Material',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: false,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 150),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLabel("Material Name"),
                _buildLockedField(
                  value: "Crushed Limestone 20mm",
                  fieldBg: fieldBg,
                  borderColor: borderColor,
                  helperText: "Material name cannot be changed in edit mode.",
                ),
                const SizedBox(height: 24),

                _buildLabel("Category"),
                _buildDropdownField(fieldBg, borderColor),
                const SizedBox(height: 24),

                _buildLabel("City"),
                _buildTextField(initialValue: "London", fieldBg: fieldBg, borderColor: borderColor, primaryCyan: primaryCyan),
                const SizedBox(height: 24),

                _buildLabel("Price (\$ per Ton)"),
                _buildPriceField(initialValue: "45.50", fieldBg: fieldBg, borderColor: borderColor, primaryCyan: primaryCyan),
                const SizedBox(height: 24),

                _buildLabel("Location Map Preview"),
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: borderColor, width: 1),
                    image: const DecorationImage(
                      image: NetworkImage('https://placeholder.com/map_dark'),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Sticky Bottom Footer
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: backgroundDark.withOpacity(0.95),
                border: const Border(top: BorderSide(color: Colors.white10, width: 0.5)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.check_circle, color: primaryCyan, size: 16),
                      SizedBox(width: 8),
                      Text(
                        "CHANGES SAVED SUCCESSFULLY",
                        style: TextStyle(
                          color: primaryCyan,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryCyan,
                        foregroundColor: backgroundDark,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        elevation: 0,
                      ),
                      child: const Text(
                        "Update Material",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildLockedField({required String value, required Color fieldBg, required Color borderColor, required String helperText}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: fieldBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: Row(
            children: [
              Expanded(child: Text(value, style: const TextStyle(color: Colors.white54, fontSize: 16))),
              const Icon(Icons.lock, color: Colors.white24, size: 20),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(helperText, style: const TextStyle(color: Color(0xFF9DB8B7), fontSize: 12)),
      ],
    );
  }

  Widget _buildTextField({required String initialValue, required Color fieldBg, required Color borderColor, required Color primaryCyan}) {
    return TextFormField(
      initialValue: initialValue,
      style: const TextStyle(color: Colors.white),
      decoration: _inputDecoration(fieldBg, borderColor, primaryCyan),
    );
  }

  Widget _buildPriceField({required String initialValue, required Color fieldBg, required Color borderColor, required Color primaryCyan}) {
    return TextFormField(
      initialValue: initialValue,
      keyboardType: TextInputType.number,
      style: const TextStyle(color: Colors.white),
      decoration: _inputDecoration(fieldBg, borderColor, primaryCyan).copyWith(
        prefixIcon: const Padding(
          padding: EdgeInsets.only(left: 16, top: 14),
          child: Text("\$", style: TextStyle(color: Color(0xFF9DB8B7), fontSize: 18, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  Widget _buildDropdownField(Color fieldBg, Color borderColor) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: fieldBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text("Construction Aggregates", style: TextStyle(color: Colors.white, fontSize: 16)),
          Icon(Icons.keyboard_arrow_down, color: Color(0xFF9DB8B7)),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration(Color fieldBg, Color borderColor, Color primaryCyan) {
    return InputDecoration(
      filled: true,
      fillColor: fieldBg,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: borderColor, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: primaryCyan, width: 1),
      ),
    );
  }
}