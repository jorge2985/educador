import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'src/core/themes/app_theme.dart';
import 'src/core/themes/theme_cubit.dart';
import 'src/presentation/routes/app_router.dart';
import 'src/core/constants/app_constants.dart';

class EduPathApp extends StatelessWidget {
  const EduPathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Gestión del tema (oscuro/claro)
        BlocProvider(
          create: (context) => ThemeCubit()..loadThemePreference(),
        ),
        // Providers globales adicionales (se agregarán después)
        // BlocProvider(create: (context) => AuthBloc()),
        // BlocProvider(create: (context) => UserBloc()),
        // BlocProvider(create: (context) => ConnectivityBloc()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            
            // Configuración del tema
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeState.themeMode,
            
            // Configuración de localización
            locale: const Locale('es', 'ES'),
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('es', 'ES'), // Español (España)
              Locale('es', 'MX'), // Español (México)
              Locale('en', 'US'), // Inglés (EEUU)
            ],
            
            // Configuración de router
            routerConfig: AppRouter.router,
            
            // Título de la aplicación
            title: AppConstants.appName,
            
            // Configuración de scroll behavior
            scrollBehavior: const MaterialScrollBehavior().copyWith(
              scrollbars: false,
              overscroll: false,
            ),
            
            // Configuración de performance (solo desarrollo)
            showPerformanceOverlay: false,
            checkerboardRasterCacheImages: false,
            checkerboardOffscreenLayers: false,
            showSemanticsDebugger: false,
            
            // Restauración de estado
            restorationScopeId: 'edupath_app',
            
            // Configuración de shortcuts
            shortcuts: WidgetsApp.defaultShortcuts,
            actions: WidgetsApp.defaultActions,
            
            // Builder para configuración global
            builder: (context, child) {
              return GestureDetector(
                onTap: () {
                  // Ocultar teclado al tocar fuera
                  FocusScopeNode currentFocus = FocusScope.of(context);
                  if (!currentFocus.hasPrimaryFocus &&
                      currentFocus.focusedChild != null) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  }
                },
                child: MediaQuery(
                  // Forzar tamaño de texto accesible
                  data: MediaQuery.of(context).copyWith(
                    textScaleFactor: MediaQuery.of(context).textScaleFactor.clamp(0.8, 1.3),
                  ),
                  child: Banner(
                    message: 'DEV', // Solo en desarrollo
                    location: BannerLocation.topEnd,
                    color: Colors.red,
                    textStyle: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    child: child!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// App para modo de mantenimiento (opcional)
class MaintenanceApp extends StatelessWidget {
  const MaintenanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF101922),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.school_rounded,
                  size: 120,
                  color: Color(0xFF137FEC),
                ),
                const SizedBox(height: 32),
                const Text(
                  '🚧 En Mantenimiento',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Estamos realizando mejoras para brindarte una mejor experiencia. '
                  'Volveremos pronto con novedades.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF137FEC)),
                ),
                const SizedBox(height: 32),
                const Text(
                  'EduPath v${AppConstants.appVersion}',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white54,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}