import 'package:flutter/material.dart';
import 'core/config/app_config.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConfig.instance.appName,
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                AppConfig.instance.appName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text('Environment: ${AppConfig.instance.flavor.name}'),
              Text('API: ${AppConfig.instance.apiBaseUrl}'),
              Text('Logging: ${AppConfig.instance.enableLogging}'),
            ],
          ),
        ),
      ),
    );
  }
}
