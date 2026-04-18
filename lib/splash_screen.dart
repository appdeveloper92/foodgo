import 'dart:async';
import 'package:flutter/material.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_text_style.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.primary, AppColors.primaryDark],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            const Text('Foodgo', style: AppTextStyle.splashLogo),
            Positioned(
              bottom: -screenSize.height * 0.02,
              left: -screenSize.width * 0.12,
              child: Image.asset(
                'assets/images/burger_splash.png',
                width: screenSize.width * .9,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}