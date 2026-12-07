import 'package:flutter/material.dart';
import 'package:trial_a/models/auth_model.dart';
import 'package:trial_a/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  Auth? auth;

  Future<bool> signUpProvider({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    final temp = await AuthService.signUp(
      name: name,
      phone: phone,
      email: email,
      password: password,
    );
    auth = temp;

    return temp.status;
  }

  Future<bool> loginProvider({
    required String email,
    required String password,
  }) async {
    final temp = await AuthService.login(email: email, password: password);
    auth = temp;

    return temp.status;
  }
}
