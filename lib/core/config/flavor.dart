import 'env_config.dart';

enum Flavor { dev, prod }

class FlavorConfig {
  final Flavor flavor;
  final String name;
  static late FlavorConfig instance;
  static late EnvConfig envConfig; // added

  FlavorConfig._internal(this.flavor, this.name);

  factory FlavorConfig({required Flavor flavor}) {
    instance = FlavorConfig._internal(flavor, flavor.name);
    FlavorConfig.envConfig = flavor == Flavor.dev ? Env.dev : Env.prod; // added
    return instance;
  }

  static bool get isDev => instance.flavor == Flavor.dev;
}
