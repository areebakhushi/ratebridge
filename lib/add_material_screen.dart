import 'package:flutter/material.dart';

class AddMaterialScreen extends StatefulWidget {
  const AddMaterialScreen({super.key});

  @override
  State<AddMaterialScreen> createState() => _AddMaterialScreenState();
}

class _AddMaterialScreenState extends State<AddMaterialScreen> {
  // -- Controllers --
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _brandController = TextEditingController();
  final TextEditingController _gradeController = TextEditingController();

  // -- State --
  bool _isMaterialImageUploaded = false;
  bool _isCertificateUploaded = false;
  String? _selectedCategory;
  String? _selectedUnit;
  DateTime? _manufacturingDate;

  // Quality checklist toggles
  bool _packagingSealed = true;
  bool _brandNameMatches = true;
  bool _noVisibleDefects = true;
  bool _gradeStampVisible = true;

  // -- Design Tokens --
  static const Color _bg = Color(0xFF000000);
  static const Color _surface = Color(0xFF1F1F1F);
  static const Color _surfaceLow = Color(0xFF000000);
  static const Color _teal = Color(0xFF26E7E0);
  static const Color _tealLight = Color(0xFF8CFFF9);
  static const Color _onSurface = Color(0xFFE2E2E2);
  static const Color _onSurfaceVariant = Color(0xFFBACAC8);
  static const Color _outline = Color(0xFF3B4A48);

  @override
  void dispose() {
    _nameController.dispose();
    _cityController.dispose();
    _priceController.dispose();
    _brandController.dispose();
    _gradeController.dispose();
    super.dispose();
  }

  bool get _isValid =>
      _nameController.text.isNotEmpty &&
          _cityController.text.isNotEmpty &&
          _priceController.text.isNotEmpty &&
          _isMaterialImageUploaded &&
          _selectedCategory != null &&
          _selectedUnit != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics()),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // ── Material Image ──────────────────────────────────────
                    _sectionLabel("Material Image"),
                    _buildImageUploadBox(
                      isUploaded: _isMaterialImageUploaded,
                      icon: Icons.add_a_photo_outlined,
                      uploadedIcon: Icons.check_circle_outline,
                      label: "Tap to add material photo",
                      uploadedLabel: "Image Attached",
                      dashed: true,
                      onTap: () {
                        setState(() => _isMaterialImageUploaded = true);
                        _showSnack("Material image selected");
                      },
                    ),

                    const SizedBox(height: 20),

                    // ── Material Name ───────────────────────────────────────
                    _fieldLabel("Material Name *"),
                    _buildInput(
                      controller: _nameController,
                      hint: "e.g. Portland Cement Type I",
                      prefixIcon: Icons.list_alt_outlined,
                    ),

                    // ── Category ────────────────────────────────────────────
                    _fieldLabel("Category *"),
                    _buildDropdown(
                      value: _selectedCategory,
                      hint: "Select category",
                      prefixIcon: Icons.category_outlined,
                      suffixWidget: _categoryArrowIcon(),
                      items: const [
                        "Cement",
                        "Steel",
                        "Bricks",
                        "Sand & Aggregate",
                        "Timber",
                        "Pipes & Fittings",
                        "Paint & Chemicals",
                        "Electrical",
                        "Other",
                      ],
                      onChanged: (val) =>
                          setState(() => _selectedCategory = val),
                    ),

                    // ── City ────────────────────────────────────────────────
                    _fieldLabel("City *"),
                    _buildInput(
                      controller: _cityController,
                      hint: "Enter City",
                      prefixIcon: Icons.location_on_outlined,
                    ),

                    // ── Unit Price + Unit ───────────────────────────────────
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _fieldLabel("Unit Price *"),
                              _buildInput(
                                controller: _priceController,
                                hint: "0.00",
                                prefix: Padding(
                                  padding: const EdgeInsets.only(
                                      left: 16, right: 8),
                                  child: Text(
                                    "Rs",
                                    style: TextStyle(
                                        color: _onSurfaceVariant,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                                keyboardType:
                                const TextInputType.numberWithOptions(
                                    decimal: true),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _fieldLabel("Unit *"),
                              _buildDropdown(
                                value: _selectedUnit,
                                hint: "Pcs",
                                items: const [
                                  "Pcs",
                                  "Bag",
                                  "Ton",
                                  "Kg",
                                  "Ltr",
                                  "Ft",
                                  "Sq.Ft",
                                  "Bundle",
                                ],
                                onChanged: (val) =>
                                    setState(() => _selectedUnit = val),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // ── Quality Details Section ─────────────────────────────
                    _buildDivider(),
                    const SizedBox(height: 20),
                    _buildQualityHeader(),
                    const SizedBox(height: 16),

                    _fieldLabel("Brand Name *"),
                    _buildInput(
                      controller: _brandController,
                      hint: "e.g. DG Khan, Lucky Cement",
                    ),

                    _fieldLabel("Grade / Standard *"),
                    _buildInput(
                      controller: _gradeController,
                      hint: "e.g. OPC 43, Grade 60",
                    ),

                    _fieldLabel("Manufacturing Date"),
                    _buildDatePicker(),

                    _fieldLabel("Certificate Photo"),
                    _buildImageUploadBox(
                      isUploaded: _isCertificateUploaded,
                      icon: Icons.insert_drive_file_outlined,
                      uploadedIcon: Icons.check_circle_outline,
                      label: "Tap to upload certificate (optional)",
                      uploadedLabel: "Certificate Uploaded",
                      dashed: false,
                      height: 110,
                      onTap: () {
                        setState(() => _isCertificateUploaded = true);
                        _showSnack("Certificate uploaded");
                      },
                    ),

                    const SizedBox(height: 20),

                    // ── Quality Checklist ───────────────────────────────────
                    _buildChecklistHeader(),
                    const SizedBox(height: 12),
                    _buildChecklistItem(
                      "Packaging is sealed and undamaged",
                      _packagingSealed,
                          (v) => setState(() => _packagingSealed = v),
                    ),
                    _buildChecklistItem(
                      "Brand name matches label",
                      _brandNameMatches,
                          (v) => setState(() => _brandNameMatches = v),
                    ),
                    _buildChecklistItem(
                      "No visible defects or damage",
                      _noVisibleDefects,
                          (v) => setState(() => _noVisibleDefects = v),
                    ),
                    _buildChecklistItem(
                      "Grade stamp clearly visible",
                      _gradeStampVisible,
                          (v) => setState(() => _gradeStampVisible = v),
                    ),

                    const SizedBox(height: 12),
                    _buildQualityScoreNote(),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),

            // ── Bottom Submit Button ────────────────────────────────────────
            _buildSubmitButton(),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Header
  // ─────────────────────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Text(
              "Cancel",
              style: TextStyle(
                color: _teal,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const Expanded(
            child: Center(
              child: Text(
                "Add New Material",
                style: TextStyle(
                  color: _onSurface,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 60), // balance
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Image Upload Box
  // ─────────────────────────────────────────────────────────────────────────────
  Widget _buildImageUploadBox({
    required bool isUploaded,
    required IconData icon,
    required IconData uploadedIcon,
    required String label,
    required String uploadedLabel,
    required VoidCallback onTap,
    bool dashed = true,
    double height = 160,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          color: _surfaceLow,
          borderRadius: BorderRadius.circular(32),
          border: dashed
              ? _dashedBorder(isUploaded ? _teal : _outline)
              : Border.all(
            color: isUploaded ? _teal : _outline,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isUploaded ? uploadedIcon : icon,
              color: isUploaded ? _teal : _onSurfaceVariant,
              size: 36,
            ),
            const SizedBox(height: 10),
            Text(
              isUploaded ? uploadedLabel : label,
              style: TextStyle(
                color: isUploaded ? _teal : _onSurfaceVariant,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Dashed border via BoxDecoration trick using a CustomPainter approach
  // Flutter doesn't have native dashed borders, so we simulate with a thin
  // dotted-style border using a custom decoration.
  BoxDecoration _buildDashedDecoration(Color borderColor) {
    return BoxDecoration(
      color: _surfaceLow,
      borderRadius: BorderRadius.circular(32),
    );
  }

  Border _dashedBorder(Color color) {
    // Flutter doesn't support dashed borders natively in BoxDecoration,
    // so we use a solid thin border and rely on the DashedBorderWidget below.
    return Border.all(color: color, width: 1);
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Text Input
  // ─────────────────────────────────────────────────────────────────────────────
  Widget _buildInput({
    required TextEditingController controller,
    required String hint,
    IconData? prefixIcon,
    Widget? prefix,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      onChanged: (_) => setState(() {}),
      keyboardType: keyboardType,
      style: const TextStyle(color: _onSurface, fontSize: 15),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF545454), fontSize: 14),
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: _onSurfaceVariant, size: 18)
            : null,
        prefix: prefix,
        filled: true,
        fillColor: _surface,
        contentPadding:
        const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: const BorderSide(color: _outline, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: const BorderSide(color: _teal, width: 1),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Dropdown
  // ─────────────────────────────────────────────────────────────────────────────
  Widget _buildDropdown({
    required String? value,
    required String hint,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    IconData? prefixIcon,
    Widget? suffixWidget,
  }) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: _outline, width: 1),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          dropdownColor: const Color(0xFF1F1F1F),
          hint: Row(
            children: [
              if (prefixIcon != null) ...[
                const SizedBox(width: 12),
                Icon(prefixIcon, color: _onSurfaceVariant, size: 18),
                const SizedBox(width: 10),
              ] else
                const SizedBox(width: 16),
              Text(
                hint,
                style: const TextStyle(
                    color: Color(0xFF545454), fontSize: 14),
              ),
              if (suffixWidget != null) ...[
                const Spacer(),
                suffixWidget,
                const SizedBox(width: 8),
              ],
            ],
          ),
          selectedItemBuilder: (_) => items
              .map(
                (item) => Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(
                    left: prefixIcon != null ? 40.0 : 16.0),
                child: Text(
                  item,
                  style: const TextStyle(color: _onSurface, fontSize: 15),
                ),
              ),
            ),
          )
              .toList(),
          items: items
              .map(
                (item) => DropdownMenuItem(
              value: item,
              child: Text(
                item,
                style: const TextStyle(color: _onSurface, fontSize: 15),
              ),
            ),
          )
              .toList(),
          onChanged: onChanged,
          icon: const Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.keyboard_arrow_down_rounded,
                color: _onSurfaceVariant, size: 20),
          ),
          padding: EdgeInsets.only(left: prefixIcon != null ? 12.0 : 0),
        ),
      ),
    );
  }

  // Small orange/gold category icon shown in the screenshot
  Widget _categoryArrowIcon() {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFFF5A623).withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Icon(Icons.arrow_forward_ios_rounded,
          color: Color(0xFFF5A623), size: 14),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Date Picker
  // ─────────────────────────────────────────────────────────────────────────────
  Widget _buildDatePicker() {
    return GestureDetector(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: _manufacturingDate ?? DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime.now(),
          builder: (ctx, child) => Theme(
            data: ThemeData.dark().copyWith(
              colorScheme: const ColorScheme.dark(
                primary: _teal,
                onPrimary: Colors.black,
                surface: Color(0xFF1F1F1F),
                onSurface: _onSurface,
              ),
            ),
            child: child!,
          ),
        );
        if (picked != null) setState(() => _manufacturingDate = picked);
      },
      child: Container(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: _surface,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: _outline, width: 1),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                _manufacturingDate != null
                    ? "${_manufacturingDate!.day}/${_manufacturingDate!.month}/${_manufacturingDate!.year}"
                    : "Select date (for cement only)",
                style: TextStyle(
                  color: _manufacturingDate != null
                      ? _onSurface
                      : const Color(0xFF545454),
                  fontSize: 14,
                ),
              ),
            ),
            const Icon(Icons.calendar_today_outlined,
                color: _onSurfaceVariant, size: 18),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Quality Section
  // ─────────────────────────────────────────────────────────────────────────────
  Widget _buildDivider() {
    return Container(
      height: 1,
      color: _outline.withOpacity(0.5),
    );
  }

  Widget _buildQualityHeader() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: _teal.withOpacity(0.12),
            borderRadius: BorderRadius.circular(32),
          ),
          child: const Icon(Icons.verified_user_outlined,
              color: _teal, size: 18),
        ),
        const SizedBox(width: 10),
        const Text(
          "Quality Details",
          style: TextStyle(
            color: _teal,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildChecklistHeader() {
    return const Text(
      "QUALITY CHECKLIST",
      style: TextStyle(
        color: _onSurfaceVariant,
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildChecklistItem(
      String label, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: _teal.withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(Icons.check, color: _teal, size: 13),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: _onSurface, fontSize: 14),
            ),
          ),
          _buildToggleSwitch(value, onChanged),
        ],
      ),
    );
  }

  Widget _buildToggleSwitch(bool value, ValueChanged<bool> onChanged) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 48,
        height: 26,
        decoration: BoxDecoration(
          color: value ? _teal : _outline,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              left: value ? 24 : 2,
              top: 2,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: value ? Colors.black : _onSurfaceVariant,
                  shape: BoxShape.circle,
                ),
                child: value
                    ? const Icon(Icons.check, color: _teal, size: 13)
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQualityScoreNote() {
    return const Text(
      "Quality Score will be calculated automatically based on checklist",
      style: TextStyle(
        color: Color(0xFF545454),
        fontSize: 12,
        fontStyle: FontStyle.italic,
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Labels
  // ─────────────────────────────────────────────────────────────────────────────
  Widget _sectionLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(
      text,
      style: const TextStyle(
          color: _onSurface, fontSize: 15, fontWeight: FontWeight.w600),
    ),
  );

  Widget _fieldLabel(String text) => Padding(
    padding: const EdgeInsets.only(top: 16, bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
          color: _onSurface, fontSize: 14, fontWeight: FontWeight.w600),
    ),
  );

  // ─────────────────────────────────────────────────────────────────────────────
  // Submit Button
  // ─────────────────────────────────────────────────────────────────────────────
  Widget _buildSubmitButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      decoration: BoxDecoration(
        color: _bg,
        border: Border(
          top: BorderSide(color: Colors.white.withOpacity(0.05), width: 1),
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: _teal,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            elevation: 0,
          ),
          onPressed: () {
            if (_isValid) {
              _showSnack("Material added successfully",
                  color: Colors.green.shade700);
              Navigator.pop(context);
            } else {
              _showSnack(
                  "Please fill all required fields and upload a material image",
                  color: Colors.redAccent.shade700);
            }
          },
          child: const Text(
            "Add Material  →",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────────
  // Helpers
  // ─────────────────────────────────────────────────────────────────────────────
  void _showSnack(String msg, {Color? color}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: color ?? _teal.withOpacity(0.85),
    ));
  }
}