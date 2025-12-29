// Widget de overlay de carga reutilizable
// Muestra un indicador de carga sobre el contenido existente
// Útil para operaciones asíncronas que bloquean la UI

import 'package:flutter/material.dart';

import '../../../../core/widgets/loading_indicator.dart';

/// Widget overlay que muestra un indicador de carga sobre el contenido
/// Bloquea la interacción del usuario mientras se muestra
class LoadingOverlay extends StatelessWidget {
  /// Indica si el overlay está visible
  final bool estaVisible;
  
  /// Mensaje opcional a mostrar debajo del indicador
  final String? mensaje;
  
  /// Color del fondo semitransparente
  final Color colorFondo;
  
  /// Si true, bloquea todas las interacciones del usuario
  final bool bloqueaInteraccion;
  
  /// Color del contenedor del loading
  final Color colorContenedor;
  
  /// Tamaño del indicador de carga
  final double tamañoIndicador;

  const LoadingOverlay({
    super.key,
    required this.estaVisible,
    this.mensaje,
    this.colorFondo = const Color(0x80000000),
    this.bloqueaInteraccion = true,
    this.colorContenedor = Colors.white,
    this.tamañoIndicador = 32,
  });

  @override
  Widget build(BuildContext context) {
    if (!estaVisible) return const SizedBox.shrink();

    return Stack(
      children: [
        // Fondo semitransparente que bloquea interacciones
        if (bloqueaInteraccion)
          Positioned.fill(
            child: Container(
              color: colorFondo,
              child: GestureDetector(
                onTap: () {}, // Bloquea interacciones
                behavior: HitTestBehavior.opaque,
              ),
            ),
          ),
        
        // Contenido del loading centrado
        Positioned.fill(
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: colorContenedor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  LoadingCircular(tamaño: tamañoIndicador),
                  if (mensaje != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      mensaje!,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF374151),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Widget overlay de carga con tema oscuro
class LoadingOverlayOscuro extends StatelessWidget {
  final bool estaVisible;
  final String? mensaje;
  final bool bloqueaInteraccion;

  const LoadingOverlayOscuro({
    super.key,
    required this.estaVisible,
    this.mensaje,
    this.bloqueaInteraccion = true,
  });

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      estaVisible: estaVisible,
      mensaje: mensaje,
      colorFondo: const Color(0xCC000000),
      bloqueaInteraccion: bloqueaInteraccion,
      colorContenedor: const Color(0xFF1C2630),
    );
  }
}

/// Widget overlay de carga minimalista (solo indicador, sin contenedor)
class LoadingOverlayMinimalista extends StatelessWidget {
  final bool estaVisible;
  final Color colorIndicador;
  final double tamaño;

  const LoadingOverlayMinimalista({
    super.key,
    required this.estaVisible,
    this.colorIndicador = Colors.white,
    this.tamaño = 32,
  });

  @override
  Widget build(BuildContext context) {
    if (!estaVisible) return const SizedBox.shrink();

    return Stack(
      children: [
        // Fondo semitransparente
        Positioned.fill(
          child: Container(
            color: const Color(0x80000000),
            child: GestureDetector(
              onTap: () {},
              behavior: HitTestBehavior.opaque,
            ),
          ),
        ),
        
        // Indicador centrado sin contenedor
        Positioned.fill(
          child: Center(
            child: LoadingCircular(
              tamaño: tamaño,
              color: colorIndicador,
            ),
          ),
        ),
      ],
    );
  }
}

/// Helper para mostrar/ocultar loading overlay fácilmente
class LoadingOverlayHelper {
  /// Muestra un loading overlay sobre el contenido actual
  static void mostrar({
    required BuildContext context,
    String? mensaje,
    bool bloqueaInteraccion = true,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.transparent,
      builder: (context) => LoadingOverlay(
        estaVisible: true,
        mensaje: mensaje,
        bloqueaInteraccion: bloqueaInteraccion,
      ),
    );
  }

  /// Oculta el loading overlay actual
  static void ocultar(BuildContext context) {
    Navigator.of(context).pop();
  }

  /// Ejecuta una función con loading overlay automático
  static Future<T> ejecutarConLoading<T>({
    required BuildContext context,
    required Future<T> Function() funcion,
    String? mensaje,
  }) async {
    mostrar(context: context, mensaje: mensaje);
    try {
      final resultado = await funcion();
      ocultar(context);
      return resultado;
    } catch (error) {
      ocultar(context);
      rethrow;
    }
  }
}

