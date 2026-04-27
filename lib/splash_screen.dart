import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Defining the theme colors from your XML
    const Color backgroundDark = Color(0xFF000000); // Matches @color/background_dark
    const Color accentTeal = Color(0xFF27E7E1);    // Matches @color/accent_teal
    const Color subtitleColor = Color(0xFFA0B0B0);
    const Color loadingTextColor = Color(0xFF809090);

    return Scaffold(
      backgroundColor: backgroundDark,
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Spacer to mimic the android:layout_marginTop="180dp"
            const SizedBox(height: 60),

            // Logo Image
            Image.asset(
              'assets/logo_ratebridge.png',
              width: 170,
              height: 103,
              color: Color(0xFF01FAFD),
            ),

            const SizedBox(height: 10), // Mimics negative margin/overlap spacing

            // Title
            const Text(
              'RateBridge',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Subtitle
            const Text(
              'Supplier Portal',
              style: TextStyle(
                color: subtitleColor,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 60),

            // Indeterminate Progress Bar
            const SizedBox(
              width: 30, // Adjusted for standard Flutter circular sizing
              height: 40,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(accentTeal),
                strokeWidth: 7,
              ),
            ),

            const SizedBox(height: 24),

            // Authentication text
            const Text(
              'Checking authentication...',
              style: TextStyle(
                color: loadingTextColor,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}