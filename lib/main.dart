import 'package:flutter/material.dart';
import 'dart:async';
import 'login_screen.dart';

void main() {
  runApp(const RateBridgeApp());
}

class RateBridgeApp extends StatelessWidget {
  const RateBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RateBridge',
      debugShowCheckedModeBanner: false,

      // THEME: This sets the Dark Mode and Teal color for the whole app
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF050505), // Pure Black
        primaryColor: const Color(0xFF01FAFD), // Your Teal Accent

        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF01FAFD),
          secondary: const Color(0xFF01FAFD),
        ),
      ),

      // The App starts at the Splash Screen
      home: const MainSplashScreen(),
    );
  }
}

class MainSplashScreen extends StatefulWidget {
  const MainSplashScreen({super.key});

  @override
  State<MainSplashScreen> createState() => _MainSplashScreenState();
}

class _MainSplashScreenState extends State<MainSplashScreen> {
  @override
  void initState() {
    super.initState();

    // TIMER: This waits for 3 seconds, then jumps to the Login Screen
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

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
              width: 250,
              height: 170,
              color: Color(0xFF20EBE8),
            ),



            // Title
            const Text(
              'RateBridge',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 7),

            // Subtitle
            const Text(
              'Supplier Portal',
              style: TextStyle(
                color: subtitleColor,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 40),

            // Indeterminate Progress Bar
            const SizedBox(
              width: 30, // Adjusted for standard Flutter circular sizing
              height: 40,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(accentTeal),
                strokeWidth: 7,
              ),
            ),

            const SizedBox(height: 15),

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