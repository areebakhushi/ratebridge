import 'package:flutter/material.dart';
import 'sign_up.dart'; // Import SignupScreen

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D), // Match profile screen bg
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(28.0),
        child: Column(
          children: [
            const SizedBox(height: 50),

            // Logo
            Center(
              child: Image.asset(
                'assets/logo_ratebridge.png',
                width: 250,
                height: 170,
                color: Color(0xFF01FAFD),
              ),
            ),

            const Text(
              "RateBridge",
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 36),

            // Email Section
            _buildLabel("Email Address"),
            const SizedBox(height: 10), 
            _buildTextField(
              hint: "supplier@company.com",
              icon: Icons.email_outlined,
            ),

            const SizedBox(height: 25), 

            // Password Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildLabel("Password"),
                const Text(
                  "Forgot Password",
                  style: TextStyle(color: Color(0xFF20EBE8), fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 10), 
            _buildTextField(
              hint: "Enter your password",
              icon: Icons.lock_outline,
              isPassword: true,
            ),

            const SizedBox(height: 32),

            // Login Button (Pill shaped)
            SizedBox(
              width: double.infinity,
              height: 65,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF01FAFD),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                ),
                onPressed: () {
                  // Add login logic
                },
                child: const Text(
                  "Login",
                  style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "————  Or continue with  ————",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),

            const SizedBox(height: 20),

            _buildGoogleButton(),

            const SizedBox(height: 40),

            // Footer: Create Account
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account? ", style: TextStyle(color: Colors.grey)),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignupScreen()),
                    );
                  },
                  child: const Text(
                    "Create account",
                    style: TextStyle(color: Color(0xFF20EBE8), fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildTextField({required String hint, required IconData icon, bool isPassword = false}) {
    return TextField(
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        prefixIcon: Icon(icon, color: Colors.grey),
        filled: true,
        fillColor: const Color(0xFF1A1A1A), 
        contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        // Applied rounded pill-shaped borders like the button
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32), 
          borderSide: BorderSide(color: Colors.grey.shade800.withValues(alpha: 0.5), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(32),
          borderSide: const BorderSide(color: Color(0xFF00E5CC), width: 1),
        ),
      ),
    );
  }

  Widget _buildGoogleButton() {
    return Container(
      height: 65,
      decoration: BoxDecoration(
        color: Colors.transparent, 
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.grey.shade800.withValues(alpha: 0.5), width: 1), 
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Colorful Google Icon
          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [
                Color(0xFF4285F4),
                Color(0xFFEA4335),
                Color(0xFFFBBC05),
                Color(0xFF34A853),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(bounds),
            child: const Text(
              "G",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Text("Continue with Google", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}