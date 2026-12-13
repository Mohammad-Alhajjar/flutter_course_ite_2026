import 'package:flutter/material.dart';
import 'package:provider_with_rest_api_example/models/request_models/login_model.dart';
import 'package:provider_with_rest_api_example/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthService authService = AuthService();
  bool isLoading = false;
  String errorMessage = "";
  bool isLogged = false;

  Future<void> login({required LoginModel loginInfo}) async {
    isLoading = true;
    notifyListeners();
    bool isLoggedResult = await authService.login(loginModel: loginInfo);
    if (!isLoggedResult) {
      isLogged = false;
      errorMessage =
          "failed to login, check your email, password and try again";
      notifyListeners();
    } else {
      isLogged = true;
      notifyListeners();
    }
    isLoading = false;
    notifyListeners();
  }
}
