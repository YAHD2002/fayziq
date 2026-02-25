import 'package:flutter/material.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/constants/colors.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColors.lightBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // Lock Icon
              const Icon(
                Icons.lock_outline_rounded,
                size: 100,
                color: TColors.primary,
              ),

              const SizedBox(height: 40),

              // App Name
              const Text(
                "Fayziq",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: TColors.textPrimary,
                ),
              ),

              const SizedBox(height: 16),

              // Tagline
              const Text(
                "Quantum-Safe Messaging for the Future",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: TColors.textPrimary,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "Your conversations are protected with next-generation post-quantum encryption.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),

              const Spacer(),

              // Continue Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.phoneLogin,
                    );
                  },
                  child: const Text("Continue"),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}