import 'package:flutter/material.dart';
import 'package:project_cp1_story/LoginScreen.dart';
import 'OtpVerificationScreen.dart';
import 'auth_service.dart';
import 'HomeScreen.dart';


class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  bool loading = false;

  void handleSignup() async {
    setState(() => loading = true);

    // Call signup
    final result = await AuthService()
        .signUp(_name.text, _email.text, _phone.text, _password.text);

    setState(() => loading = false);

    if (result == "success") {
      // SEND OTP
      AuthService.sendOtp(_email.text.trim());

      // GO TO OTP SCREEN
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => OTPScreen(email: _email.text.trim()),
        ),
      );
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(result ?? "Signup error")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: _name, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: _email, decoration: const InputDecoration(labelText: "Email")),
            TextField(controller: _phone, decoration: const InputDecoration(labelText: "Phone")),
            TextField(
              controller: _password,
              decoration: const InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: loading ? null : handleSignup,
              child: loading
                  ? const CircularProgressIndicator()
                  : const Text("Create Account"),
            ),
          ],
        ),
      ),
    );
  }
}
