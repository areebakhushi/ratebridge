import 'package:flutter/material.dart';
import 'verification_screen.dart'; // Import VerificationScreen

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _agreedToTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D), // Match login/profile screen bg
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    alignment: Alignment.centerLeft,
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Text(
                    "Sign Up",
                    style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 48),
                ],
              ),

              const SizedBox(height: 10),
              const Text(
                "Join RateBridge",
                style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 6),

              _inputLabel("Business Name"),
              _customInput("e.g., Apex Materials Ltd", Icons.store_outlined),

              _inputLabel("Email Address"),
              _customInput("name@company.com", Icons.email_outlined),

              _inputLabel("Password"),
              _customInput("Create a password", Icons.lock_outline, isPassword: true),

              _inputLabel("City / Region"),
              _customInput("Operating city", Icons.location_on_outlined),

              _inputLabel("Contact Number"),
              _customInput("+92 00-0000-0000", Icons.phone_outlined),

              const SizedBox(height: 14),

              // Interactive Terms Checkbox
              Row(
                children: [
                  Checkbox(
                    value: _agreedToTerms, 
                    onChanged: (val) {
                      setState(() {
                        _agreedToTerms = val ?? false;
                      });
                    },
                    activeColor: const Color(0xFF01FAFD),
                    side: const BorderSide(color: Color(0xFF7A8D8D)),
                  ),
                  const Expanded(
                    child: Text(
                      "I agree to the Terms of Service and Privacy Policy.",
                      style: TextStyle(color: Color(0xFF7A8D8D), fontSize: 14),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 34),

              // Submit Button -> Stays Accent Teal regardless of checkbox state
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF01FAFD),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                  ),
                  onPressed: () {
                    if (_agreedToTerms) {
                      // Navigate to Verification Screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const VerificationScreen()),
                      );
                    } else {
                      // Show validation message if terms not agreed
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please agree to the Terms and Conditions", style: TextStyle(color: Colors.white)),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                    }
                  },
                  child: const Text(
                    "Submit",
                    style: TextStyle(
                      color: Colors.black, 
                      fontSize: 20, 
                      fontWeight: FontWeight.bold
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 21),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already a member? ", style: TextStyle(color: Color(0xFF7A8D8D), fontSize: 16)),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      "Log In",
                      style: TextStyle(color: Color(0xFF01FAFD), fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputLabel(String label) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 8),
        child: Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _customInput(String hint, IconData icon, {bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white30),
        prefixIcon: Icon(icon, color: Colors.grey),
        filled: true,
        fillColor: const Color(0xFF1A1A1A), // Match profile item bg
        contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32), // Pill shape like login
          borderSide: BorderSide(color: Colors.grey.shade800.withValues(alpha: 0.5), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: const BorderSide(color: Color(0xFF00E5CC), width: 1),
        ),
      ),
    );
  }
}