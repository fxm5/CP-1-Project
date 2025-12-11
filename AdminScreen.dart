// import 'package:flutter/material.dart';
//
// class AdminScreen extends StatelessWidget {
//   const AdminScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Admin Welcome")),
//       body: const Center(child: Text("Welcome, Admin!")),
//     );
//   }
// }

import 'package:flutter/material.dart';

import 'auth_service.dart';

import 'LoginScreen.dart';

class AdminScreen extends StatelessWidget {

  const AdminScreen({super.key});

  Future<void> logout(BuildContext context) async {

    await AuthService().logout();

    Navigator.pushAndRemoveUntil(

      context,

      MaterialPageRoute(builder: (_) => const LoginScreen()),

          (route) => false, // remove all previous pages

    );

  }

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text("Admin Panel"),

        actions: [

          IconButton(

            icon: const Icon(Icons.logout),

            onPressed: () => logout(context),

          ),

        ],

      ),

      body: const Center(

        child: Text(

          "Welcome, Admin!",

          style: TextStyle(fontSize: 22),

        ),

      ),

    );

  }

}

