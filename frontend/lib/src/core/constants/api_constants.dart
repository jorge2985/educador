// Constantes relacionadas con la API y comunicación con el backend
// Centraliza todas las URLs, endpoints y configuraciones de red

class ApiConstants {
  // URLs base
  static const String baseUrl = 'http://localhost:8080';
  static const String apiVersion = '/api/v1';
  static const String baseApiUrl = '$baseUrl$apiVersion';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Headers
  static const String headerContentType = 'Content-Type';
  static const String headerAuthorization = 'Authorization';
  static const String headerAccept = 'Accept';
  static const String contentTypeJson = 'application/json';
  static const String contentTypeFormData = 'multipart/form-data';

  // Endpoints de Autenticación
  static const String authLogin = '/auth/login';
  static const String authRegister = '/auth/register';
  static const String authLogout = '/auth/logout';
  static const String authRefresh = '/auth/refresh';
  static const String authForgotPassword = '/auth/forgot-password';
  static const String authResetPassword = '/auth/reset-password';
  static const String authVerifyEmail = '/auth/verify-email';
  static const String authChangePassword = '/auth/change-password';

  // Endpoints de Usuario
  static const String userProfile = '/users/profile';
  static const String userUpdateProfile = '/users/profile';
  static const String userAvatar = '/users/avatar';
  static const String userProgress = '/users/progress';
  static const String userStats = '/users/stats';

  // Endpoints de Aprendizaje
  static const String learningAreas = '/learning/areas';
  static const String learningAreaDetail = '/learning/areas/:areaId';
  static const String learningLevels = '/learning/areas/:areaId/levels';
  static const String learningLevelDetail = '/learning/levels/:levelId';
  static const String learningStages = '/learning/levels/:levelId/stages';
  static const String learningStageDetail = '/learning/stages/:stageId';
  static const String learningUnits = '/learning/stages/:stageId/units';
  static const String learningUnitDetail = '/learning/units/:unitId';
  static const String learningStartUnit = '/learning/units/:unitId/start';
  static const String learningCompleteUnit = '/learning/units/:unitId/complete';
  static const String learningProgress = '/learning/progress';

  // Endpoints de Evaluaciones
  static const String evaluations = '/evaluations';
  static const String evaluationDetail = '/evaluations/:evaluationId';
  static const String evaluationStart = '/evaluations/:evaluationId/start';
  static const String evaluationSubmit = '/evaluations/:evaluationId/submit';
  static const String evaluationAttempts = '/evaluations/:evaluationId/attempts';
  static const String evaluationResults = '/evaluations/:evaluationId/results';

  // Endpoints de Pagos
  static const String paymentsCreateIntent = '/payments/create-intent';
  static const String paymentsCreateCheckout = '/payments/create-checkout-session';
  static const String paymentsWebhook = '/payments/webhook';
  static const String subscriptions = '/subscriptions';
  static const String subscriptionDetail = '/subscriptions/:subscriptionId';
  static const String subscriptionCancel = '/subscriptions/:subscriptionId/cancel';
  static const String subscriptionRenew = '/subscriptions/:subscriptionId/renew';
  static const String pricing = '/pricing';

  // Endpoints de Administración
  static const String adminUsers = '/admin/users';
  static const String adminUserDetail = '/admin/users/:userId';
  static const String adminContent = '/admin/content';
  static const String adminContentGenerate = '/admin/content/generate';
  static const String adminContentReview = '/admin/content/:contentId/review';
  static const String adminAnalytics = '/admin/analytics';
  static const String adminStats = '/admin/stats';

  // Endpoints de IA
  static const String aiGenerateContent = '/ai/generate';
  static const String aiValidateContent = '/ai/validate';
  static const String aiReviewContent = '/ai/review';

  // Métodos helper para construir URLs con parámetros
  static String buildUrl(String endpoint, {Map<String, String>? params}) {
    String url = endpoint;
    if (params != null) {
      params.forEach((key, value) {
        url = url.replaceAll(':$key', value);
      });
    }
    return '$baseApiUrl$url';
  }

  static String buildAuthUrl(String endpoint) {
    return buildUrl(endpoint);
  }

  static String buildUserUrl(String endpoint, {String? userId}) {
    if (userId != null && endpoint.contains(':userId')) {
      return buildUrl(endpoint, params: {'userId': userId});
    }
    return buildUrl(endpoint);
  }

  static String buildLearningUrl(String endpoint, {
    String? areaId,
    String? levelId,
    String? stageId,
    String? unitId,
  }) {
    final params = <String, String>{};
    if (areaId != null) params['areaId'] = areaId;
    if (levelId != null) params['levelId'] = levelId;
    if (stageId != null) params['stageId'] = stageId;
    if (unitId != null) params['unitId'] = unitId;
    
    return buildUrl(endpoint, params: params.isNotEmpty ? params : null);
  }

  static String buildEvaluationUrl(String endpoint, {String? evaluationId}) {
    if (evaluationId != null && endpoint.contains(':evaluationId')) {
      return buildUrl(endpoint, params: {'evaluationId': evaluationId});
    }
    return buildUrl(endpoint);
  }

  static String buildPaymentUrl(String endpoint, {String? subscriptionId}) {
    if (subscriptionId != null && endpoint.contains(':subscriptionId')) {
      return buildUrl(endpoint, params: {'subscriptionId': subscriptionId});
    }
    return buildUrl(endpoint);
  }

  static String buildAdminUrl(String endpoint, {String? userId, String? contentId}) {
    final params = <String, String>{};
    if (userId != null) params['userId'] = userId;
    if (contentId != null) params['contentId'] = contentId;
    
    return buildUrl(endpoint, params: params.isNotEmpty ? params : null);
  }

  // Códigos de estado HTTP comunes
  static const int statusOk = 200;
  static const int statusCreated = 201;
  static const int statusNoContent = 204;
  static const int statusBadRequest = 400;
  static const int statusUnauthorized = 401;
  static const int statusForbidden = 403;
  static const int statusNotFound = 404;
  static const int statusConflict = 409;
  static const int statusUnprocessableEntity = 422;
  static const int statusTooManyRequests = 429;
  static const int statusInternalServerError = 500;
  static const int statusBadGateway = 502;
  static const int statusServiceUnavailable = 503;

  // Mensajes de error comunes
  static const String errorNetwork = 'Error de conexión';
  static const String errorTimeout = 'Tiempo de espera agotado';
  static const String errorUnauthorized = 'No autorizado';
  static const String errorForbidden = 'Acceso denegado';
  static const String errorNotFound = 'Recurso no encontrado';
  static const String errorServer = 'Error del servidor';
  static const String errorUnknown = 'Error desconocido';

  // Configuración de reintentos
  static const int maxRetryAttempts = 3;
  static const Duration retryDelay = Duration(seconds: 2);

  // Configuración de caché
  static const Duration cacheDuration = Duration(minutes: 15);
  static const Duration cacheShortDuration = Duration(minutes: 5);
  static const Duration cacheLongDuration = Duration(hours: 1);
}

