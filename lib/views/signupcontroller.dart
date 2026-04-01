import 'package:flutter/material.dart';

class SignupController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Get email value
  String get email => emailController.text.trim();
  // Get password value
  String get password => passwordController.text.trim();

  // Clear all fields
  void clearFields() {
    emailController.clear();
    passwordController.clear();
  }

  // Dispose controllers
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }
}
