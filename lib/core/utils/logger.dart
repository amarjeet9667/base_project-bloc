class Logger {
  const Logger._();

  static void d(String message) {
    // ignore: avoid_print
    print('[DEBUG] $message');
  }

  static void e(String message, [Object? error]) {
    // ignore: avoid_print
    print('[ERROR] $message ${error ?? ''}');
  }
}
