import 'package:flutter/material.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/constants/colors.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final nameController = TextEditingController();

  void continueToApp() {
    if (nameController.text.trim().isEmpty) {
      return;
    }

    // Later:
    // Save profile data to Firestore
    // Generate PQ keys
    // Store secure data

    Navigator.pushReplacementNamed(context, AppRoutes.chatList);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColors.lightBackground,
      appBar: AppBar(
        title: const Text("Profile Setup"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            const SizedBox(height: 30),

            // Profile Avatar
            const CircleAvatar(
              radius: 50,
              backgroundColor: TColors.primary,
              child: Icon(
                Icons.person,
                size: 50,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Set Your Profile Name",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: TColors.textPrimary,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "This name will be visible to your contacts.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 30),

            // Name Input Field
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Enter your name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Continue Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: continueToApp,
                child: const Text("Continue"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}