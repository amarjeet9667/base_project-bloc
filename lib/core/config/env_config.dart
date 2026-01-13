class EnvConfig {
  final String baseUrl;
  final bool enableLogging;
  final String appName; // added

  const EnvConfig({
    required this.baseUrl,
    this.enableLogging = false,
    required this.appName,
  });
}

class Env {
  // Development
  static const EnvConfig dev = EnvConfig(
    baseUrl: 'https://dev.api.example.com',
    enableLogging: true,
    appName: 'MyApp Dev',
  );

  // Production
  static const EnvConfig prod = EnvConfig(
    baseUrl: 'https://api.example.com',
    enableLogging: false,
    appName: 'MyApp',
  );
}
