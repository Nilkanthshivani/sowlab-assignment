import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;

  final ApiService _apiService = ApiService();

  Future<void> login(
      BuildContext context, String email, String password) async {
    isLoading = true;
    notifyListeners();

    try {
      var response = await _apiService.loginUser({
        "email": email,
        "password": password,
        "role": "farmer",
        "device_token": "123456",
        "type": "email",
        "social_id": "",
      });

      if (response["success"] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Login Successful")),
        );

        // 👉 next screen later
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response["message"] ?? "Login failed")),
        );
      }
    } catch (e) {
      print("ERROR: $e");
    }

    isLoading = false;
    notifyListeners();
  }
}