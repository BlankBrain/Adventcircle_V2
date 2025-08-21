class AppConfig {
  AppConfig._();
  
  // API Configuration
  static const String baseUrl = 'https://api.adventcircle.com/v1';
  static const String apiVersion = 'v1';
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language';
  static const String onboardingKey = 'onboarding_completed';
  
  // App Configuration
  static const String appName = 'AdventCircle';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  
  // Feature Flags
  static const bool enableDonations = true;
  static const bool enableEvents = true;
  static const bool enableProducts = true;
  static const bool enableCommunity = true;
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // Cache Duration
  static const Duration cacheValidDuration = Duration(hours: 1);
  static const Duration imageCacheDuration = Duration(days: 7);
}