import 'package:flutter/material.dart';
import 'package:project_cp1_story/ForgetPasswordScreen.dart';
import 'HomeScreen.dart';
import 'OtpVerificationScreen.dart';
import 'SignUpScreen.dart';
import 'auth_service.dart';
import 'AdminScreen.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void login() async {
    final result = await AuthService().login(emailController.text, passwordController.text);

    if (result == "success") {
      if (AuthService().getCurrentUserRole() == "admin") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AdminScreen()),
        );
      } else {
        AuthService.generateOtp();
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => OTPScreen(email: emailController.text)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: emailController, decoration: const InputDecoration(labelText: "Email")),
            const SizedBox(height: 20),
            TextField(controller: passwordController, decoration: const InputDecoration(labelText: "Password"), obscureText: true),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgetPasswordScreen()));
              },
              child: const Text("Forget Password?"),
            ),

            ElevatedButton(onPressed: login, child: const Text("Login")),
            const SizedBox(height: 20),
            // ---- Google Login ----
             //const SizedBox(height: 10),
             // ElevatedButton(
             //   onPressed: () async {
             //     final result = await AuthService().googleLogin();
             //     if (result == "success") {
             //       Navigator.pushReplacement(
             //         context,
             //         MaterialPageRoute(
             //             builder: (context) => const HomeScreen()),
             //       );
             //     }
             //   },
             //   child: const Text("Login with Google"),
             // ),
            TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreen()));
              },
              child: const Text("Create an account"),
            ),
          ],
        ),
      ),
    );
  }
}





