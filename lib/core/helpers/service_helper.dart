import 'package:bloc_session_2/core/resources/app_constants.dart';
import 'package:bloc_session_2/main.dart';

class ServiceHelper {
  static Map<String, dynamic> getHeader({bool isNeedToken = false}) {
    return isNeedToken
        ? {
            "accept": "*/*",
            "Authorization":
                "Bearer ${storage.getString(AppConstants.tokenKey)}",
          }
        : {"accept": "*/*"};
  }
}
