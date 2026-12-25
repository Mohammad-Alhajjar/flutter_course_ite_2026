
import '../constants/app_keys.dart';
import '../../main.dart';

class ServiceHelper {
  static Map<String, dynamic> getHeader({bool isNeedToken = false}) {
    return isNeedToken
        ? {
            "accept": "*/*",
            "Authorization":
                "Bearer ${storage.getString(AppKeys.tokenKey)}",
          }
        : {"accept": "*/*"};
  }
}
