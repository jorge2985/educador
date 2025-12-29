import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'src/app.dart';
import 'src/core/utils/logger.dart';
import 'src/data/service_locator.dart' as di;

void main() async {
  // Configuración inicial estricta
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configurar logging
  Logger.init();
  
  try {
    // Configuración del sistema
    await _setupSystemConfig();
    
    // Inicializar dependencias
    await di.init();
    
    // Ejecutar aplicación
    runApp(const EduPathApp());
  } catch (error, stackTrace) {
    Logger.error('Error fatal durante la inicialización', error, stackTrace);
    // Mostrar pantalla de error
    runApp(const ErrorApp());
  }
}

Future<void> _setupSystemConfig() async {
  // Orientación preferida (portrait por defecto)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Estilo de barra de estado
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: Colors.white,
    systemNavigationBarIconBrightness: Brightness.dark,
  ));
  
  // Configurar gestos de navegación
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
}

// App de error para fallos críticos
class ErrorApp extends StatelessWidget {
  const ErrorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline_rounded,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Algo salió mal',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'La aplicación encontró un error crítico. Por favor, reinicia la aplicación.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: () {
                    // Intentar reiniciar la app
                    main();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF137FEC),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.refresh),
                  label: const Text(
                    'Reintentar',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                TextButton.icon(
                  onPressed: () {
                    // Enviar reporte de error (podría abrir correo)
                    // TODO: Implementar reporte de errores
                  },
                  icon: const Icon(Icons.bug_report, size: 16),
                  label: const Text(
                    'Reportar error',
                    style: TextStyle(fontSize: 14),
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