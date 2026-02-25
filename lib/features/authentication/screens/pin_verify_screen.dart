import 'package:flutter/material.dart';
import '../../../routes/app_routes.dart';
import '../../../utils/constants/colors.dart';
import '../../../utils/services/secure_storage_service.dart';

class PinVerifyScreen extends StatefulWidget {
  const PinVerifyScreen({super.key});

  @override
  State<PinVerifyScreen> createState() => _PinVerifyScreenState();
}

class _PinVerifyScreenState extends State<PinVerifyScreen> {
  final pinController = TextEditingController();
  final storage = SecureStorageService();

  String errorText = "";

  Future<void> verifyPin() async {
    final savedPin = await storage.getPin();

    if (pinController.text.trim() == savedPin) {
      Navigator.pushReplacementNamed(context, AppRoutes.chatList);
    } else {
      setState(() {
        errorText = "Incorrect PIN. Try again.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColors.lightBackground,
      appBar: AppBar(
        title: const Text("Enter PIN"),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.lock,
              size: 80,
              color: TColors.primary,
            ),
            const SizedBox(height: 30),
            const Text(
              "Enter your security PIN",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: pinController,
              keyboardType: TextInputType.number,
              obscureText: true,
              maxLength: 6,
              decoration: const InputDecoration(
                hintText: "Enter PIN",
              ),
            ),
            if (errorText.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  errorText,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: verifyPin,
              child: const Text("Unlock"),
            ),
          ],
        ),
      ),
    );
  }
}