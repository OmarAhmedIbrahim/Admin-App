import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

void showSnakBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

Future<bool> loginUsingEmailPass(
    {required String emailAddress,
    required String password,
    required BuildContext context}) async {
  try {
    await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: emailAddress, password: password);
    return true;
  } on FirebaseAuthException catch (e) {
    String errorMessage = 'Login failed';
    if (e.code == 'user-not-found') {
      errorMessage = 'User not found';
    } else if (e.code == 'wrong-password') {
      errorMessage = 'Wrong Password';
    } else if (e.code == 'invalid-email') {
      errorMessage = 'Invalid email';
    } else if (e.code == 'invalid-credential') {
      errorMessage = 'Either the Email or the Password are wrong';
    }
    
    // Check if context is still mounted before showing snackbar
    if (context.mounted) {
      showSnakBar(context, errorMessage);
    }
    return false;
  } catch (e) {
    // Handle any other exceptions
    if (context.mounted) {
      showSnakBar(context, 'An unexpected error occurred');
    }
    return false;
  }
}