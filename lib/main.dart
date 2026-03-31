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
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Image
            Image.asset(
              'assets/logo_ratebridge.png',
              width: 250,
              height: 140, // Reduced height to pull text closer
              fit: BoxFit.contain,
            ),
            
            // Using Transform to pull text up and close the gap with logo
            Transform.translate(
              offset: const Offset(0, -20),
              child: Column(
                children: [
                  const Text(
                    "RateBridge",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                  
                  const Text(
                    "Supplier Portal",
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF8A9997),
                    ),
                  ),

                  const SizedBox(height: 8), 

                  const Text(
                    "Checking authentication...",
                    style: TextStyle(color: Color(0xFF4F6161), fontSize: 13),
                  ),

                  const SizedBox(height: 25), 

                  // Bold ProgressBar
                  const SizedBox(
                    width: 50,
                    height: 50,
                    child: CircularProgressIndicator(
                      strokeWidth: 10,
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF01FAFD)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}