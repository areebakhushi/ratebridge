import 'package:flutter/material.dart';

class EditMaterialScreen extends StatefulWidget {
  final String materialName;
  final String category;
  final String city;
  final String unitPrice;
  final String unit;

  const EditMaterialScreen({
    super.key,
    required this.materialName,
    required this.category,
    required this.city,
    required this.unitPrice,
    required this.unit,
  });

  @override
  State<EditMaterialScreen> createState() => _EditMaterialScreenState();
}

class _EditMaterialScreenState extends State<EditMaterialScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _cityController;
  late final TextEditingController _priceController;
  late final TextEditingController _categoryController;

  bool _isSuccessVisible = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.materialName);
    _cityController = TextEditingController(text: widget.city);
    _priceController = TextEditingController(text: widget.unitPrice);
    _categoryController = TextEditingController(text: widget.category);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _cityController.dispose();
    _priceController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color backgroundDark = Color(0xFF0D0D0D);
    const Color primaryTeal = Color(0xFF00E5CC);
    const Color fieldBg = Color(0xFF1A1A1A);
    final Color borderColor = Colors.grey.shade800.withOpacity(0.5);

    return Scaffold(
      backgroundColor: backgroundDark,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: backgroundDark,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Edit Material',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  
                  _fieldLabel("Material Name"),
                  _buildPillInput(_nameController, "Material Name", Icons.edit_note_outlined, fieldBg, borderColor, primaryTeal),
                  
                  _fieldLabel("Category"),
                  _buildPillInput(_categoryController, "Category", Icons.category_outlined, fieldBg, borderColor, primaryTeal),
                  
                  _fieldLabel("City"),
                  _buildPillInput(_cityController, "City", Icons.location_on_outlined, fieldBg, borderColor, primaryTeal),
                  
                  _fieldLabel("Price (Rs per ${widget.unit})"),
                  _buildPillInput(_priceController, "0.00", Icons.payments_outlined, fieldBg, borderColor, primaryTeal, isNumber: true),
                  
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          // Bottom Action Area
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: backgroundDark,
              border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05), width: 1)),
            ),
            child: Column(
              children: [
                if (_isSuccessVisible)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.check_circle, color: primaryTeal, size: 16),
                        SizedBox(width: 8),
                        Text(
                          "CHANGES SAVED SUCCESSFULLY",
                          style: TextStyle(color: primaryTeal, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                        ),
                      ],
                    ),
                  ),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() => _isSuccessVisible = true);
                      Future.delayed(const Duration(seconds: 2), () {
                        if (mounted) Navigator.pop(context);
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF01FAFD),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                      elevation: 0,
                    ),
                    child: const Text(
                      "Update Material",
                      style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _fieldLabel(String label) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 8, left: 4),
    child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
  );

  Widget _buildPillInput(TextEditingController controller, String hint, IconData icon, Color fill, Color border, Color focus, {bool isNumber = false}) {
    return TextField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      style: const TextStyle(color: Colors.white, fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white30),
        prefixIcon: Icon(icon, color: Colors.grey, size: 20),
        filled: true,
        fillColor: fill,
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: BorderSide(color: border, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: BorderSide(color: focus, width: 1),
        ),
      ),
    );
  }
}
