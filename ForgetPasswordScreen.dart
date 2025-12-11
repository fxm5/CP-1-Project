import 'package:flutter/material.dart';
import 'OtpVerificationScreen.dart';
import 'auth_service.dart';
import 'LoginScreen.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final emailController = TextEditingController();
  bool loading = false;

  void sendReset() async {
    setState(() => loading = true);

    final result =
    await AuthService().sendResetEmail(emailController.text.trim());

    setState(() => loading = false);

    if (result == "success") {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OTPScreen(email: emailController.text),
        ),
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(result!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Forget Password")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Enter your registered email to receive a reset link",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email Address",
                prefixIcon: const Icon(Icons.email),
                filled: true,
                fillColor: Colors.lightBlue[100],
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: loading ? null : sendReset,
              child: loading
                  ? const CircularProgressIndicator()
                  : const Text("Send Reset Link"),
            )
          ],
        ),
      ),
    );
  }
}
