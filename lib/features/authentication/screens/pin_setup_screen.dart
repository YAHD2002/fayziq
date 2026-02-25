import 'package:flutter/material.dart';

import '../../../routes/app_routes.dart';
import '../../../utils/services/secure_storage_service.dart';
import '../../../utils/services/pq_key_service.dart';

class PinSetupScreen extends StatefulWidget {
  const PinSetupScreen({super.key});

  @override
  State<PinSetupScreen> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends State<PinSetupScreen> {
  final TextEditingController pinController = TextEditingController();

  Future<void> savePin() async {
    if (pinController.text.length < 4) return;

    final storage = SecureStorageService();

    // Save PIN securely
    await storage.savePin(pinController.text.trim());

    // Generate Post-Quantum key pair
    final pqService = PQKeyService();
    final keys = pqService.generateKeyPair();

    // Save private key securely
    await storage.savePrivateKey(keys["privateKey"]!);

    Navigator.pushReplacementNamed(context, AppRoutes.profileSetup);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create PIN")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Text(
              "Create a 4–6 digit security PIN",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: pinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 6,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter PIN",
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: savePin,
              child: const Text("Continue"),
            ),
          ],
        ),
      ),
    );
  }
}