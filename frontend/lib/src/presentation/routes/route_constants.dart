// Archivo que contiene todas las constantes de rutas de la aplicación
// Centraliza los nombres de rutas para evitar errores de tipado

class RouteConstants {
  // Rutas públicas (accesibles sin autenticación)
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  
  // Rutas principales (requieren autenticación)
  static const String dashboard = '/dashboard';
  static const String learning = '/learning';
  static const String profile = '/profile';
  static const String settings = '/settings';
  
  // Rutas de aprendizaje
  static const String areaDetail = '/learning/area/:areaId';
  static const String levelDetail = '/learning/area/:areaId/level/:levelId';
  static const String unitDetail = '/learning/unit/:unitId';
  static const String evaluation = '/evaluation/:evaluationId';
  
  // Rutas de pago y suscripción
  static const String pricing = '/pricing';
  static const String payment = '/payment/:planId';
  static const String subscription = '/subscription';
  
  // Rutas administrativas (solo para administradores)
  static const String adminDashboard = '/admin/dashboard';
  static const String contentManager = '/admin/content';
  static const String userManager = '/admin/users';
  static const String analytics = '/admin/analytics';
  
  // Rutas de error
  static const String notFound = '/404';
  static const String maintenance = '/maintenance';
  static const String error = '/error';
  
  // Métodos de ayuda para construir rutas con parámetros
  static String buildAreaDetailRoute(String areaId) => '/learning/area/$areaId';
  static String buildLevelDetailRoute(String areaId, String levelId) => 
      '/learning/area/$areaId/level/$levelId';
  static String buildUnitDetailRoute(String unitId) => '/learning/unit/$unitId';
  static String buildEvaluationRoute(String evaluationId) => '/evaluation/$evaluationId';
  static String buildPaymentRoute(String planId) => '/payment/$planId';
}