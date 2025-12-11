import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'HomeScreen.dart';

class ResetPasswordScreen extends StatefulWidget {
  final String email;
  const ResetPasswordScreen({super.key, required this.email});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final oldPass = TextEditingController();
  final newPass = TextEditingController();
  final confirmPass = TextEditingController();
  bool loading = false;
  bool showOld = false;
  bool showNew = false;
  bool showConfirm = false;

  void changePass() async {
    if (newPass.text != confirmPass.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match")),
      );
      return;
    }

    setState(() => loading = true);

    final result = await AuthService().changePassword(newPass.text);

    setState(() => loading = false);

    if (result == "success") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result ?? "Error")),
      );
    }
  }

  Widget passwordField(
      TextEditingController controller, String label, bool obscure, VoidCallback toggle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          obscureText: !obscure,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.lightBlue[100],
            prefixIcon: const Icon(Icons.lock),
            suffixIcon: IconButton(
              icon: Icon(obscure ? Icons.visibility_off : Icons.visibility),
              onPressed: toggle,
            ),
          ),
        ),
        const SizedBox(height: 15),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reset Password")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Email"),
            TextField(
              readOnly: true,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.lightBlue[100],
                prefixIcon: const Icon(Icons.email),
                hintText: widget.email,
              ),
            ),

            const SizedBox(height: 15),

            passwordField(oldPass, "Old Password", showOld,
                    () => setState(() => showOld = !showOld)),
            passwordField(newPass, "New Password", showNew,
                    () => setState(() => showNew = !showNew)),
            passwordField(confirmPass, "Confirm Password", showConfirm,
                    () => setState(() => showConfirm = !showConfirm)),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: loading ? null : changePass,
              child: const Text("Reset Password"),
            ),

            const SizedBox(height: 10),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Back to Profile"),
            ),
          ],
        ),
      ),
    );
  }
}
