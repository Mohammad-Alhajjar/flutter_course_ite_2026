import 'package:bloc_session_2/core/resources/app_constants.dart';
import 'package:bloc_session_2/core/resources/app_url.dart';
import 'package:bloc_session_2/main.dart';
import 'package:bloc_session_2/models/login_model.dart';
import 'package:dio/dio.dart';

class AuthService {
  Dio dio = Dio();
  late Response response;

  Future<bool> login({required LoginModel loginInfo}) async {
    try {
      response = await dio.post(
        "${AppUrl.baseUrl}/${AppUrl.login}",
        data: loginInfo.toMap(),
      );
      if (response.statusCode == 200) {
        await storage.setString(AppConstants.tokenKey, response.data["token"]);
        print("======================Auth Success===============");
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }

  void signUp() {}
  void signout() {}
}
