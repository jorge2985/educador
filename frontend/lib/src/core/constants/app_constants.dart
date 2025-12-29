class AppConstants {
  static const String appName = 'EduPath';
  static const String appVersion = '1.0.0';
  static const int appBuildNumber = 1;
  
  // API Endpoints (desarrollo)
  static const String baseUrl = 'http://localhost:8080';
  static const String apiVersion = '/api/v1';
  
  // Tiempos de timeout
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  // Configuración de caché
  static const Duration cacheDuration = Duration(minutes: 15);
  
  // Rutas de assets
  static const String imagesPath = 'assets/images/';
  static const String iconsPath = 'assets/icons/';
  static const String lottiePath = 'assets/lottie/';
  
  // Configuración de paginación
  static const int itemsPerPage = 20;
  static const int maxRetryAttempts = 3;
  
  // Valores por defecto
  static const double defaultBorderRadius = 12.0;
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
}