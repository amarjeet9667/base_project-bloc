import '../constants/app_urls.dart';

class ApiEndpoints {
  const ApiEndpoints._();
  static String get baseUrl => AppUrls.baseApi; // now gets dynamic URL!
  static const String login = AppUrls.login;
  static const String logout = AppUrls.logout;
}
