// import 'package:stacked/stacked.dart';
// import 'package:stacked_services/stacked_services.dart';
// import '../../../app/app.locator.dart';
// import '../../../app/app.router.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class loginViewModel extends BaseViewModel {
//   final _navService = locator<NavigationService>();
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   String email = '';
//   String password = '';

//   Future<void> onLogIn() async {
//     setBusy(true);
//     try {
//       await _auth.signInWithEmailAndPassword(email: email, password: password);
//       _navService.navigateToHomeView();
//     } on FirebaseAuthException catch (e) {
//       print('Login Error: ${e.message}');
//     } finally {
//       setBusy(false);
//     }
//   }

//   void onSignUpPressed() {
//     _navService.navigateToSignUpView(); // ✅ go to signup
//   }

//   void onBackPressed() {
//     _navService.back();
//   }

//   void onGoogleSignUp() {}
//   void onTwitterSignUp() {}
//   void onAppleSignUp() {}
// }
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginViewModel extends BaseViewModel {
  final _navService = locator<NavigationService>();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ✅ Controllers for login fields
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void onGoogleLogin() {}
  void onTwitterLogin() {}
  void onAppleLogin() {}
  void onGoogleSignUp() {}
  void onTwitterSignUp() {}
  void onAppleSignUp() {}

  Future<void> logIn() async {
    setBusy(true);

    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      _navService.navigateToHomeView();
    } on FirebaseAuthException catch (e) {
      print('Login error: ${e.message}');
    } finally {
      setBusy(false);
    }
  }

  void onSignUpPressed() {
    _navService.navigateToSignUpView();
  }

  void onBackPressed() {
    _navService.back();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
