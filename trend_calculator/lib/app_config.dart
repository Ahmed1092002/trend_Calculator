class AppConfig {
  static const String appName = 'حاسبة مؤشرات البورصة';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'تطبيق متقدم لحساب وتحليل مؤشرات البورصة والأسهم';

  // API Configuration (if needed in future)
  static const String baseUrl = '';
  static const String apiKey = '';

  // App Settings
  static const bool enableAnalytics = false;
  static const bool enableCrashReporting = false;
  static const bool enableNotifications = false;

  // Default Values
  static const double defaultChartHeight = 300.0;
  static const int defaultDataPoints = 20;
  static const double defaultConfidenceThreshold = 0.7;
}
