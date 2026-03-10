import 'core/config/app_config.dart';
import 'main.dart' as app;

void main() {
  AppConfig.init(
    flavor: Flavor.dev,
    appName: 'Flutter Boilerplate (DEV)',
    apiBaseUrl: 'https://api-dev.example.com',
    enableLogging: true,
  );

  app.main();
}
