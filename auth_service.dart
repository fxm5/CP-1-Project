import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'main.dart';
import 'HomeScreen.dart';
import 'LoginScreen.dart';
import 'dart:math';


// class AuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _db = FirebaseFirestore.instance;
//
//   // ---------------------- OTP ----------------------
//   static String? generatedOtp;
//
//   static String generateOtp() {
//     final random = Random();
//     generatedOtp = (100000 + random.nextInt(900000)).toString();
//     print("Generated OTP: $generatedOtp"); // for testing
//     return generatedOtp!;
//   }
//
//   static bool verifyOtp(String otp) {
//     return generatedOtp == otp;
//   }
//
//   // ---------------------- SIGN UP ----------------------
//   Future<String?> signUp(name, email, phone, password) async {
//     try {
//       final userCred = await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//
//       await _db.collection("users").doc(userCred.user!.uid).set({
//         "name": name,
//         "email": email,
//         "phone": phone,
//         "createdAt": DateTime.now(),
//       });
//
//       return "success";
//     } catch (e) {
//       return e.toString();
//     }
//   }
//
//   //---------------------- LOGIN ----------------------
//   Future<String?> login(email, password) async {
//     try {
//       await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       return "success";
//     } catch (e) {
//       return e.toString();
//     }
//   }
//
//
//   // ---------------------- GOOGLE LOGIN ----------------------
//   Future<String?> googleLogin() async {
//     try {
//       final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
//       if (googleUser == null) return "cancelled";
//
//       final GoogleSignInAuthentication googleAuth =
//       await googleUser.authentication;
//
//       final credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );
//
//       await _auth.signInWithCredential(credential);
//
//       return "success";
//     } catch (e) {
//       return e.toString();
//     }
//   }
//
//   // ---------------------- FORGOT PASSWORD ----------------------
//   Future<String?> sendResetEmail(email) async {
//     try {
//       await _auth.sendPasswordResetEmail(email: email);
//       return "success";
//     } catch (e) {
//       return e.toString();
//     }
//   }
//
//   // ---------------------- RESET PASSWORD (AFTER LOGIN) ----------------------
//   Future<String?> changePassword(String newPassword) async {
//     try {
//       await _auth.currentUser!.updatePassword(newPassword);
//       return "success";
//     } catch (e) {
//       return e.toString();
//     }
//   }
//
//   // ---------------------- LOGOUT ----------------------
//   Future<void> logout() async {
//     await _auth.signOut();
//   }
// }

// import 'dart:math';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'main.dart';
// import 'HomeScreen.dart';
// import 'LoginScreen.dart';
//
// class AuthService {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _db = FirebaseFirestore.instance;
//
//   // ---------------------- OTP ----------------------
//   static String? generatedOtp;
//
//   static String generateOtp() {
//     final random = Random();
//     generatedOtp = (100000 + random.nextInt(900000)).toString();
//     print("Generated OTP: $generatedOtp"); // for testing
//     return generatedOtp!;
//   }
//
//   static bool verifyOtp(String otp) {
//     return generatedOtp == otp;
//   }
//
//   // ---------------------- SIGN UP ----------------------
//   Future<String?> signUp(name, email, phone, password) async {
//     try {
//       final userCred = await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//
//       await _db.collection("users").doc(userCred.user!.uid).set({
//         "name": name,
//         "email": email,
//         "phone": phone,
//         "createdAt": DateTime.now(),
//       });
//
//       return "success";
//     } catch (e) {
//       return e.toString();
//     }
//   }
//
//   // ---------------------- LOGIN ----------------------
//   Future<String?> login(email, password) async {
//     try {
//       await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//
//       // After successful login, generate OTP for verification
//       generateOtp();
//
//       return "otp"; // <-- tell LoginScreen to go to OTP screen
//     } catch (e) {
//       return e.toString();
//     }
//   }
//
//   // ---------------------- GOOGLE LOGIN ----------------------
//   Future<String?> googleLogin() async {
//     try {
//       final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
//       if (googleUser == null) return "cancelled";
//
//       final GoogleSignInAuthentication googleAuth =
//       await googleUser.authentication;
//
//       final credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );
//
//       await _auth.signInWithCredential(credential);
//
//       return "success";
//     } catch (e) {
//       return e.toString();
//     }
//   }
//
//   // ---------------------- FORGOT PASSWORD ----------------------
//   Future<String?> sendResetEmail(email) async {
//     try {
//       await _auth.sendPasswordResetEmail(email: email);
//       return "success";
//     } catch (e) {
//       return e.toString();
//     }
//   }
//
//   // ---------------------- RESET PASSWORD (AFTER LOGIN) ----------------------
//   Future<String?> changePassword(String newPassword) async {
//     try {
//       await _auth.currentUser!.updatePassword(newPassword);
//       return "success";
//     } catch (e) {
//       return e.toString();
//     }
//   }
//
//   // ---------------------- LOGOUT ----------------------
//   Future<void> logout() async {
//     await _auth.signOut();
//   }
// }


//
// class AuthService {
//   static String? _generatedOtp;
//   static String? _currentUserRole; // "user" or "admin"
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _db = FirebaseFirestore.instance;
//
//   // Sign up new user
//   Future<String?> signUp(name, email, phone, password) async {
//     try {
//       final userCred = await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//
//       await _db.collection("users").doc(userCred.user!.uid).set({
//         "name": name,
//         "email": email,
//         "phone": phone,
//         "createdAt": DateTime.now(),
//       });
//
//       return "success";
//     } catch (e) {
//       return e.toString();
//     }
//   }
// //admin
//   Future<String?> admin(String email, String password) async {
//     if (email == "admin@example.com" && password == "admin123") {
//       _currentUserRole = "admin";
//     } else {
//       _currentUserRole = "user";
//     }
//     return "success";
//   }
//
//   // Login
//   Future<String?> login(String email, String password) async {
//     if (email == "admin@example.com" && password == "admin123") {
//       _currentUserRole = "admin";
//     } else {
//       _currentUserRole = "user";
//     }
//     return "success";
//   }
//
//   // Get current user role
//   String? getCurrentUserRole() => _currentUserRole;
//
//   // Generate OTP
//   static void generateOtp() {
//     _generatedOtp = (Random().nextInt(900000) + 100000).toString();
//     print("OTP Sent: $_generatedOtp");
//   }
//
//   // Verify OTP
//   static bool verifyOtp(String otp) {
//     return otp == _generatedOtp;
//   }
//
//   // Change password
//   Future<String?> changePassword(String newPassword) async {
//     return "success";
//   }
//
//   // Send password reset email
//   Future<String?> sendResetEmail(String email) async {
//     return "success";
//   }
//
//   // Google login
//   Future<String?> googleLogin() async {
//     _currentUserRole = "user";
//     return "success";
//   }
//
//   // ---------------- Logout ----------------
//   Future<void> logout() async {
//     _currentUserRole = null;
//     _generatedOtp = null;
//     print("User logged out");
//   }
// }

import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static String? _generatedOtp;
  static String? _currentUserRole; // "user" or "admin"

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ---------------- SIGN UP ----------------
  Future<String?> signUp(String name, String email, String phone, String password) async {
    try {
      final userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      await _db.collection("users").doc(userCred.user!.uid).set({
        "name": name,
        "email": email,
        "phone": phone,
        "createdAt": DateTime.now(),
      });

      return "success";
    } catch (e) {
      return e.toString();
    }
  }

  // ---------------- ADMIN LOGIN ----------------
  Future<String?> admin(String email, String password) async {
    if (email == "admin@example.com" && password == "admin123") {
      _currentUserRole = "admin";
    } else {
      _currentUserRole = "user";
    }
    return "success";
  }

  // ---------------- LOGIN ----------------
  Future<String?> login(String email, String password) async {
    if (email == "admin@example.com" && password == "admin123") {
      _currentUserRole = "admin";
    } else {
      _currentUserRole = "user";
    }
    return "success";
  }

  // ---------------- ROLE ----------------
  String? getCurrentUserRole() => _currentUserRole;

  // ---------------- OTP ----------------
  static void sendOtp(String email) {
    generateOtp();

    print("------ OTP SENT TO: $email ------");
    print("OTP: $_generatedOtp");
  }

  static void generateOtp() {
    _generatedOtp = (Random().nextInt(900000) + 100000).toString();
  }

  static bool verifyOtp(String otp) {
    return otp == _generatedOtp;
  }

  // ---------------- CHANGE PASSWORD ----------------
  Future<String?> changePassword(String newPassword) async {
    return "success";
  }

  // ---------------- SEND RESET EMAIL ----------------
  Future<String?> sendResetEmail(String email) async {
    return "success";
  }

  // ---------------- GOOGLE LOGIN ----------------
  Future<String?> googleLogin() async {
    _currentUserRole = "user";
    return "success";
  }

  // ---------------- LOGOUT ----------------
  Future<void> logout() async {
    _currentUserRole = null;
    _generatedOtp = null;
    print("User logged out");
  }
}
