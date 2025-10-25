import 'package:flutter/material.dart';
import 'package:travel_app_demo/model/auth_fire_model.dart';
import 'package:travel_app_demo/service/auth_fire_serv.dart';

class AuthController with ChangeNotifier {
  final AuthService service = AuthService();

  bool isLoading = false;

  Future<void> register(AuthModel user, BuildContext context) async {
    isLoading = true;
    notifyListeners();

    final result = await service.registerUser(user);
    isLoading = false;
    notifyListeners();

    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registration Successful!')),
      );
      Navigator.pop(context); // Go to login
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result)),
      );
    }
  }

  Future<void> login(String email, String password, BuildContext context) async {
    isLoading = true;
    notifyListeners();

    final result = await service.loginUser(email, password);
    isLoading = false;
    notifyListeners();

    if (result == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login Successful!')),
      );
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result)),
      );
    }
  }

  Future<void> logout() async {
    await service.logout();
  }
}
