import 'package:dio/dio.dart';
import 'package:rest_api_final_v2/models/login_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../main.dart';

// String token = '';
Future<bool> login({required LoginModel loginInfo}) async {
  Dio dio = Dio();
  try {
    Response response = await dio.post(
      "https://doctor-booking-app-backend-6f8j.onrender.com/login",
      data: loginInfo.toMap(),
    );
    if (response.statusCode == 200) {
      // token = response.data["token"];
      storage.setString("token", response.data["token"]);
      return true;
    } else {
      return false;
    }
  } catch (e) {
    print(e);
    return false;
  }
}
