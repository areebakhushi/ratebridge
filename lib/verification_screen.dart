import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'appeal_screen.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      resizeToAvoidBottomInset: true,
      body: Container(
        color: Colors.black,
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _buildTopBar(context),
                      const SizedBox(height: 40),
                      _buildLogo(),
                      const SizedBox(height: 10),
                      _buildTitle(),
                      const SizedBox(height: 12),
                      _buildStatusBadge(),
                      const SizedBox(height: 20),
                      _buildDescription(),
                      
                      const SizedBox(height: 32),
                      _buildCheckStatusButton(context),
                      
                      const SizedBox(height: 40),
                      
                      _buildContactSupport(context),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'RateBridge',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        IconButton(
          icon: const Icon(Icons.logout, color: Colors.white, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }

  Widget _buildCheckStatusButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF01FAFD),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
          elevation: 0,
        ),
        onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const DashboardScreen()),
            (route) => false,
          );
        },
        child: const Text(
          'Check Status',
          style: TextStyle(
            color: Color(0xFF020202),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Image.asset(
      'assets/logo_ratebridge.png',
      width: 250,
      height: 170,
      color: const Color(0xFF01FAFD),
    );
  }

  Widget _buildTitle() {
    return const Text(
      'Account Under Review',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Colors.white,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildStatusBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white24, width: 1),
      ),
      child: const Text(
        '● STATUS: PENDING',
        style: TextStyle(
          color: Color(0xFF01FAFD),
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildDescription() {
    return const Text(
      'Hang tight! We are currently verifying your supplier details to ensure quality on RateBridge. This process usually takes 24-48 hours.',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Color(0xFFB0BABA),
        fontSize: 16,
        height: 1.5,
      ),
    );
  }

  Widget _buildContactSupport(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Taking longer than expected?',
          style: TextStyle(color: Color(0xFFB0BABA), fontSize: 14),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AppealScreen()),
            );
          },
          child: const Text(
            'Contact Support ↗',
            style: TextStyle(
              color: Color(0xFF01FAFD),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}
