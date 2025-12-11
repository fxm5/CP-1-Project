import 'package:flutter/material.dart';
import 'HomeScreen.dart';
import 'auth_service.dart';

class OTPScreen extends StatefulWidget {
  final String email;

  const OTPScreen({super.key, required this.email});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final otpController = TextEditingController();

  void verify() {
    if (AuthService.verifyOtp(otpController.text.trim())) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Wrong OTP! Try again")),
      );
    }
  }

  void resendOtp() {
    AuthService.sendOtp(widget.email);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("New OTP sent")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Verify OTP")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text("OTP sent to: ${widget.email}",
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),

            TextField(
              controller: otpController,
              decoration: const InputDecoration(
                labelText: "Enter OTP",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: verify,
              child: const Text("Verify"),
            ),

            const SizedBox(height: 20),
            TextButton(
              onPressed: resendOtp,
              child: const Text("Resend OTP"),
            ),
          ],
        ),
      ),
    );
  }
}
