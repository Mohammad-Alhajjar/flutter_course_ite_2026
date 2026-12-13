import 'package:dio/dio.dart';
import 'package:provider_with_rest_api_example/main.dart';
import 'package:provider_with_rest_api_example/models/request_models/login_model.dart';

class AuthService {
  Future<bool> login({required LoginModel loginModel}) async {
    Dio dio = Dio();
    try {
      Response response = await dio.post(
        "https://doctor-booking-app-backend-6f8j.onrender.com/login",
        data: loginModel.toMap(),
      );
      if (response.statusCode == 200) {
        await sharedPreferences.setString("token", response.data["token"]);
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }
}
