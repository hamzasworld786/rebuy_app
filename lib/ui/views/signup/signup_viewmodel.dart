import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignUpViewModel extends BaseViewModel {
  final _navService = locator<NavigationService>();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ✅ Controllers for the fields
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void onGoogleLogin() {}
  void onTwitterLogin() {}
  void onAppleLogin() {}
  void onGoogleSignUp() {}
  void onTwitterSignUp() {}
  void onAppleSignUp() {}

  Future<void> createAccount() async {
    setBusy(true);

    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);
      await userCredential.user!.updateDisplayName(name);

      _navService.navigateToHomeView();
    } on FirebaseAuthException catch (e) {
      print('Error: ${e.message}');
    } finally {
      setBusy(false);
    }
  }

  void onLoginPressed() {
    _navService.navigateToLoginView();
  }

  void onBackPressed() {
    _navService.back();
  }

  // Dispose controllers when viewmodel is destroyed
  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
