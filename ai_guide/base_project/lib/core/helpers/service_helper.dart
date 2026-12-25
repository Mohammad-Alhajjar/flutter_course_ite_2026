class ServiceHelper {
  static Map<String, dynamic> getHeader({bool isNeedToken = false}) {
    return isNeedToken
        ? {"accept": "*/*", "Authorization": "Bearer "}
        : {"accept": "*/*"};
  }
}
