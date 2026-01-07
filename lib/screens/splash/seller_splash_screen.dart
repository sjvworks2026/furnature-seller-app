import 'package:flutter/material.dart';
import '../../theme/seller_colors.dart';
import '../auth/seller_auth_screen.dart';

class SellerSplashScreen extends StatefulWidget {
  const SellerSplashScreen({super.key});

  @override
  State<SellerSplashScreen> createState() => _SellerSplashScreenState();
}

class _SellerSplashScreenState extends State<SellerSplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const SellerAuthScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBeige,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// Logo
            Image.asset(
              'assets/images/Furnature.png',
              height: 250,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 16),

            /// App Name
            const Text(
              'Furnature',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: darkText,
              ),
            ),

            const SizedBox(height: 6),

            /// Tagline
            Text(
              'Sell->Manage->Grow',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: darkText.withValues(alpha: 0.7),
                letterSpacing: 1,
              ),
            ),

            const SizedBox(height: 14),

            /// Seller App Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: primaryGreen,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Seller Portal',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
