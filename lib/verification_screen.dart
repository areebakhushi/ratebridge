import 'package:flutter/material.dart';
import 'dashboard_screen.dart'; // Import DashboardScreen

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000), // Pure black
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "RateBridge",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.logout, color: Colors.white, size: 28),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),

              const SizedBox(height: 50), // Reduced gap above logo

              Image.asset(
                'assets/logo_ratebridge.png',
                width: 250,
                height: 170,
                color: Color(0xFF20EBE8),
              ),

              const SizedBox(height: 5), // Decreased gap between logo and text

              const Text(
                "Account Under Review",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8), // Reduced gap beneath title

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF000000),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white24, width: 1),
                ),
                child: const Text(
                  "● STATUS: PENDING",
                  style: TextStyle(
                    color: Color(0xFF01FAFD),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15), // Reduced gap beneath badge

              const Text(
                "Hang tight! We are currently verifying your supplier details to ensure quality on RateBridge. This process usually takes 24-48 hours.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFB0BABA),
                  fontSize: 16,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 20), // Reduced gap before button

              // "Check Status" Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF01FAFD),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const DashboardScreen()),
                      (route) => false,
                    );
                  },
                  child: const Text(
                    "Check Status",
                    style: TextStyle(
                      color: Color(0xFF020202),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Taking longer than expected? ",
                    style: TextStyle(color: Color(0xFFB0BABA)),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      "Contact Support ↗",
                      style: TextStyle(
                        color: Color(0xFF01FAFD),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}