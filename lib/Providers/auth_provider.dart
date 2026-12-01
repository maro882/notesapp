import 'package:flutter/material.dart';
import '../Services/auth_services.dart';
import '../models/auth_model.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? authModel;

  Future<bool> loginDataProvider({
    required String email,
    required String password,
  }) async {
    final tempModel = await AuthServices.loginData(
      email: email,
      password: password,
    );
    authModel = tempModel;
    return tempModel.status;
  }

  Future<bool> signUpDataProvider({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    final tempModel = await AuthServices.signUpData(
      name: name,
      phone: phone,
      email: email,
      password: password,
    );
    authModel = tempModel;
    return tempModel.status;
  }
}
