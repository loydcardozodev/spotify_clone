import 'package:logging/logging.dart';

enum AppFlavor { development, staging, production, firebase }

class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.apiBaseUrl,
    required this.logLevel,
  });

  final AppFlavor flavor;
  final String apiBaseUrl;
  final Level logLevel;

  bool get isDevelopment => flavor == AppFlavor.development;
  bool get isProduction => flavor == AppFlavor.production;

  static const development = AppConfig(
    flavor: AppFlavor.development,
    apiBaseUrl: 'http://localhost:8080',
    logLevel: Level.ALL,
  );

  static const staging = AppConfig(
    flavor: AppFlavor.staging,
    apiBaseUrl: 'https://staging-api.example.com',
    logLevel: Level.INFO,
  );

  static const production = AppConfig(
    flavor: AppFlavor.production,
    apiBaseUrl: 'https://api.example.com',
    logLevel: Level.WARNING,
  );

  static const firebase = AppConfig(
    flavor: AppFlavor.firebase,
    apiBaseUrl: 'https://your-project.firebaseapp.com',
    logLevel: Level.INFO,
  );
}
