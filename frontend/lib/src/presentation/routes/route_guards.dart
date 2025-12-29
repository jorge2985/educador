import 'package:go_router/go_router.dart';

import '../../data/service_locator.dart' as di;
import '../../core/utils/logger.dart';

// Clase base para todos los guards de ruta
abstract class RouteGuard {
  /// Verifica si el usuario puede acceder a la ruta
  /// Devuelve `true` si el acceso es permitido, `false` si debe redirigir
  Future<bool> canAccess(GoRouterState state);
  
  /// Ruta a la que redirigir si el acceso es denegado
  String get redirectRoute;
}

// Guard que verifica autenticación del usuario
class AuthRouteGuard implements RouteGuard {
  @override
  Future<bool> canAccess(GoRouterState state) async {
    try {
      // TODO: Implementar verificación real de autenticación
      // Por ahora siempre retorna true para desarrollo
      Logger.debug('Verificando autenticación para ruta: ${state.uri}');
      return true;
    } catch (error) {
      Logger.error('Error en AuthRouteGuard', error);
      return false;
    }
  }

  @override
  String get redirectRoute => RouteConstants.login;
}

// Guard que verifica si el usuario tiene suscripción premium
class SubscriptionRouteGuard implements RouteGuard {
  @override
  Future<bool> canAccess(GoRouterState state) async {
    try {
      // Verificar si la ruta requiere suscripción premium
      final rutasPremium = [
        RouteConstants.evaluation,
        RouteConstants.unitDetail,
      ];
      
      final requierePremium = rutasPremium.any((ruta) => 
          state.uri.path.contains(ruta.replaceAll('/:id', '')));
      
      if (!requierePremium) {
        return true;
      }
      
      // TODO: Implementar verificación real de suscripción
      Logger.debug('Verificando suscripción para ruta premium: ${state.uri}');
      return true; // Temporalmente siempre true
    } catch (error) {
      Logger.error('Error en SubscriptionRouteGuard', error);
      return false;
    }
  }

  @override
  String get redirectRoute => RouteConstants.pricing;
}

// Guard que verifica rol de administrador
class AdminRouteGuard implements RouteGuard {
  @override
  Future<bool> canAccess(GoRouterState state) async {
    try {
      // Verificar si la ruta es administrativa
      final esRutaAdmin = state.uri.path.startsWith('/admin');
      
      if (!esRutaAdmin) {
        return true;
      }
      
      // TODO: Implementar verificación real de rol de administrador
      Logger.debug('Verificando rol admin para ruta: ${state.uri}');
      return true; // Temporalmente siempre true
    } catch (error) {
      Logger.error('Error en AdminRouteGuard', error);
      return false;
    }
  }

  @override
  String get redirectRoute => RouteConstants.dashboard;
}

// Guard que verifica mantenimiento del sistema
class MaintenanceRouteGuard implements RouteGuard {
  @override
  Future<bool> canAccess(GoRouterState state) async {
    try {
      // TODO: Verificar si el sistema está en mantenimiento
      // Podría leer de una configuración en SharedPreferences
      final enMantenimiento = false; // Temporalmente false
      
      if (enMantenimiento && state.uri.path != RouteConstants.maintenance) {
        Logger.debug('Sistema en mantenimiento, redirigiendo...');
        return false;
      }
      
      return true;
    } catch (error) {
      Logger.error('Error en MaintenanceRouteGuard', error);
      return true; // En caso de error, permitir acceso
    }
  }

  @override
  String get redirectRoute => RouteConstants.maintenance;
}

// Guard compuesto que ejecuta múltiples guards en secuencia
class CompositeRouteGuard implements RouteGuard {
  final List<RouteGuard> guards;

  CompositeRouteGuard(this.guards);

  @override
  Future<bool> canAccess(GoRouterState state) async {
    for (final guard in guards) {
      final puedeAcceder = await guard.canAccess(state);
      if (!puedeAcceder) {
        Logger.debug('Acceso denegado por ${guard.runtimeType}');
        return false;
      }
    }
    return true;
  }

  @override
  String get redirectRoute {
    // Retorna la primera ruta de redirección de los guards
    // En la práctica, debería manejarse de forma más sofisticada
    return guards.first.redirectRoute;
  }
}