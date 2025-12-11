import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'HomeScreen.dart';
import 'LoginScreen.dart';
import 'auth_service.dart';
import 'ForgetPasswordScreen.dart';
import 'OtpVerificationScreen.dart';
import 'SignUpScreen.dart';
import 'ResetPasswordScreen.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  DatabaseReference databaseRef = FirebaseDatabase.instance.reference();
  databaseRef.child('messages').set({
    'message':'Hello',
  });
  runApp(const AIStoryApp());
}

class AIStoryApp extends StatelessWidget {
  const AIStoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Story Generator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginScreen(),
    );
  }
}


