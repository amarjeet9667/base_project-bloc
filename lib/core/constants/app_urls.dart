import 'package:base_bloc/core/config/flavor.dart';

class AppUrls {
  const AppUrls._();
  
  static String get baseApi => FlavorConfig.envConfig.baseUrl; // now dynamic!
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
}
