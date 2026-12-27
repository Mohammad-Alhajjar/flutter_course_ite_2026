class ServiceHelper {
  /// Returns the request headers, and adds an auth token when it is needed.
  static Map<String, dynamic> getHeader({bool isNeedToken = false}) {
    return isNeedToken
        ? {
            'Content-Type': 'application/json',
            "Authorization": "Bearer 'YOUR ACCESS TOKEN'",
            "accept": "*/*",
          }
        : {"accept": "*/*", 'Content-Type': 'application/json'};
  }
}
