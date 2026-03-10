enum Flavor {
  dev,
  prod,
}

class AppConfig {
  final Flavor flavor;
  final String appName;
  final String apiBaseUrl;
  final bool enableLogging;

  AppConfig({
    required this.flavor,
    required this.appName,
    required this.apiBaseUrl,
    required this.enableLogging,
  });

  static late AppConfig instance;

  static void init({
    required Flavor flavor,
    required String appName,
    required String apiBaseUrl,
    required bool enableLogging,
  }) {
    instance = AppConfig(
      flavor: flavor,
      appName: appName,
      apiBaseUrl: apiBaseUrl,
      enableLogging: enableLogging,
    );
  }

  bool get isDevelopment => flavor == Flavor.dev;
  bool get isProduction => flavor == Flavor.prod;
}
