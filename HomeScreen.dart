import 'package:flutter/material.dart';
import 'auth_service.dart';
import 'LoginScreen.dart';


// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Welcome"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () async {
//               await AuthService().logout();
//
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (_) => const HomeScreen()),
//               );
//             },
//           )
//         ],
//       ),
//       body: const Center(
//         child: Text("You are logged in!", style: TextStyle(fontSize: 24)),
//       ),
//     );
//   }
// }


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: const Center(
        child: Text(
          "Logged in successfully!",
          style: TextStyle(fontSize: 22),
        ),

      ),
    );
  }
}



