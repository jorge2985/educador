import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'route_constants.dart';
import 'route_guards.dart';
import '../../core/utils/logger.dart';

// Configuración principal del enrutador de la aplicación
// Utiliza go_router para navegación declarativa con soporte para deep linking
class AppRouter {
  // Instancia única del router
  static late final GoRouter router;
  
  // Inicializa el router con todas las rutas configuradas
  static void initialize({RouteGuard? routeGuard}) {
    final guard = routeGuard ?? CompositeRouteGuard([
      AuthRouteGuard(),
      SubscriptionRouteGuard(),
      AdminRouteGuard(),
      MaintenanceRouteGuard(),
    ]);
    
    router = GoRouter(
      debugLogDiagnostics: true,
      initialLocation: RouteConstants.welcome,
      redirect: (context, state) async {
        // Aplicar guards de ruta
        final puedeAcceder = await guard.canAccess(state);
        if (!puedeAcceder) {
          Logger.debug('Redirigiendo a: ${guard.redirectRoute}');
          return guard.redirectRoute;
        }
        return null; // No redirigir, acceso permitido
      },
      routes: [
        // Ruta de bienvenida (pública)
        GoRoute(
          path: RouteConstants.welcome,
          name: 'welcome',
          builder: (context, state) {
            // TODO: Importar y usar WelcomePage
            return const PlaceholderWidget(
              titulo: 'Página de Bienvenida',
              descripcion: 'Esta es la página de bienvenida de EduPath',
            );
          },
        ),
        
        // Ruta de login (pública)
        GoRoute(
          path: RouteConstants.login,
          name: 'login',
          builder: (context, state) {
            // TODO: Importar y usar LoginPage
            return const PlaceholderWidget(
              titulo: 'Inicio de Sesión',
              descripcion: 'Página para autenticarse en la aplicación',
            );
          },
        ),
        
        // Ruta de registro (pública)
        GoRoute(
          path: RouteConstants.register,
          name: 'register',
          builder: (context, state) {
            // TODO: Importar y usar RegisterPage
            return const PlaceholderWidget(
              titulo: 'Registro',
              descripcion: 'Página para crear una nueva cuenta',
            );
          },
        ),
        
        // Ruta principal del dashboard
        GoRoute(
          path: RouteConstants.dashboard,
          name: 'dashboard',
          builder: (context, state) {
            // TODO: Importar y usar DashboardPage
            return const PlaceholderWidget(
              titulo: 'Dashboard Principal',
              descripcion: 'Vista principal del usuario autenticado',
            );
          },
        ),
        
        // Ruta de detalles de área de aprendizaje
        GoRoute(
          path: RouteConstants.areaDetail,
          name: 'areaDetail',
          builder: (context, state) {
            final areaId = state.pathParameters['areaId'] ?? '';
            // TODO: Importar y usar AreaDetailPage
            return PlaceholderWidget(
              titulo: 'Área de Aprendizaje',
              descripcion: 'Detalles del área ID: $areaId',
            );
          },
        ),
        
        // Ruta de evaluación
        GoRoute(
          path: RouteConstants.evaluation,
          name: 'evaluation',
          builder: (context, state) {
            final evaluationId = state.pathParameters['evaluationId'] ?? '';
            // TODO: Importar y usar EvaluationPage
            return PlaceholderWidget(
              titulo: 'Evaluación',
              descripcion: 'Página de evaluación ID: $evaluationId',
            );
          },
        ),
        
        // Ruta de administración
        GoRoute(
          path: RouteConstants.adminDashboard,
          name: 'adminDashboard',
          builder: (context, state) {
            // TODO: Importar y usar AdminDashboardPage
            return const PlaceholderWidget(
              titulo: 'Panel de Administración',
              descripcion: 'Panel para administradores del sistema',
            );
          },
        ),
        
        // Ruta de error 404
        GoRoute(
          path: RouteConstants.notFound,
          name: 'notFound',
          builder: (context, state) {
            return const NotFoundPage();
          },
        ),
        
        // Ruta de mantenimiento
        GoRoute(
          path: RouteConstants.maintenance,
          name: 'maintenance',
          builder: (context, state) {
            return const MaintenancePage();
          },
        ),
      ],
      
      // Manejo de errores
      errorBuilder: (context, state) {
        Logger.error('Error de navegación', state.error);
        return const NotFoundPage();
      },
    );
  }
}

// Clase para manejar el delegate del router (opcional para funcionalidades avanzadas)
class AppRouterDelegate {
  final RouteGuard routeGuard;
  
  AppRouterDelegate({required this.routeGuard});
}

// Widget placeholder temporal para rutas no implementadas
class PlaceholderWidget extends StatelessWidget {
  final String titulo;
  final String descripcion;
  
  const PlaceholderWidget({
    super.key,
    required this.titulo,
    required this.descripcion,
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        backgroundColor: const Color(0xFF137FEC),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.construction_rounded,
                size: 64,
                color: Color(0xFF137FEC),
              ),
              const SizedBox(height: 20),
              Text(
                titulo,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111418),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                descripcion,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF637588),
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  // Navegar de regreso
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go(RouteConstants.dashboard);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF137FEC),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                child: const Text('Volver'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Página de error 404 personalizada
class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '404',
              style: TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: Color(0xFF137FEC),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Página no encontrada',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'La página que buscas no existe o ha sido movida.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => context.go(RouteConstants.dashboard),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF137FEC),
                foregroundColor: Colors.white,
              ),
              child: const Text('Ir al Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}

// Página de mantenimiento
class MaintenancePage extends StatelessWidget {
  const MaintenancePage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101922),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.settings_suggest_rounded,
                size: 100,
                color: Color(0xFF137FEC),
              ),
              const SizedBox(height: 30),
              const Text(
                'Modo Mantenimiento',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Estamos realizando mejoras para brindarte una mejor experiencia.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Volveremos pronto.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 30),
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF137FEC)),
              ),
              const SizedBox(height: 40),
              const Text(
                'EduPath',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white54,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Inicializar el router en main.dart
void setupRouter() {
  AppRouter.initialize();
}