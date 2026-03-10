import 'core/config/app_config.dart';
import 'main.dart' as app;

void main() {
  AppConfig.init(
    flavor: Flavor.prod,
    appName: 'Flutter Boilerplate',
    apiBaseUrl: 'https://api.example.com',
    enableLogging: false,
  );

  app.main();
}
