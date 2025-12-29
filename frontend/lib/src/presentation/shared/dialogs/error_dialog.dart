// Diálogos para mostrar errores al usuario
// Proporciona una experiencia consistente al manejar errores

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/widgets/custom_button.dart';
import '../../../../core/utils/logger.dart';

/// Diálogo de error estándar
class DialogoError extends StatelessWidget {
  final String titulo;
  final String mensaje;
  final String? codigoError;
  final String textoBoton;
  final VoidCallback? onAceptar;
  final VoidCallback? onReintentar;
  final bool mostrarDetalles;

  const DialogoError({
    super.key,
    required this.titulo,
    required this.mensaje,
    this.codigoError,
    this.textoBoton = 'Aceptar',
    this.onAceptar,
    this.onReintentar,
    this.mostrarDetalles = false,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icono de error
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFFECACA),
                  width: 2,
                ),
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                color: Color(0xFFDC2626),
                size: 30,
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Título
            Text(
              titulo,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111418),
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 8),
            
            // Mensaje de error
            Text(
              mensaje,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            
            if (codigoError != null) ...[
              const SizedBox(height: 12),
              Text(
                'Código: $codigoError',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                  fontFamily: 'monospace',
                ),
              ),
            ],
            
            const SizedBox(height: 24),
            
            // Botones de acción
            Row(
              children: [
                if (onReintentar != null) ...[
                  Expanded(
                    child: BotonSecundario(
                      texto: 'Reintentar',
                      onPressed: () {
                        Navigator.of(context).pop();
                        onReintentar!();
                      },
                      borderRadius: 12,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
                
                Expanded(
                  child: BotonPrimario(
                    texto: textoBoton,
                    onPressed: () {
                      Navigator.of(context).pop();
                      onAceptar?.call();
                    },
                    colorFondo: const Color(0xFFDC2626),
                    borderRadius: 12,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ],
            ),
            
            // Enlace para ver detalles (solo en desarrollo)
            if (mostrarDetalles && codigoError != null) ...[
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  _mostrarDetallesError(context, codigoError!);
                },
                child: const Text(
                  'Ver detalles técnicos',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _mostrarDetallesError(BuildContext context, String codigoError) {
    Logger.debug('Mostrando detalles de error: $codigoError');
    
    // Copiar código de error al portapapeles
    Clipboard.setData(ClipboardData(text: codigoError));
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Código de error copiado al portapapeles'),
        backgroundColor: Colors.green,
      ),
    );
  }
}

/// Diálogo de error de conexión
class DialogoErrorConexion extends StatelessWidget {
  final VoidCallback onReintentar;
  final VoidCallback? onAlternativa;

  const DialogoErrorConexion({
    super.key,
    required this.onReintentar,
    this.onAlternativa,
  });

  @override
  Widget build(BuildContext context) {
    return DialogoError(
      titulo: 'Sin conexión',
      mensaje: 'No hay conexión a internet disponible. '
          'Verifica tu conexión e intenta nuevamente.',
      codigoError: 'NETWORK_ERROR',
      onReintentar: onReintentar,
      onAceptar: onAlternativa,
      textoBoton: onAlternativa != null ? 'Cancelar' : 'Aceptar',
    );
  }
}

/// Diálogo de error del servidor
class DialogoErrorServidor extends StatelessWidget {
  final int? codigoEstado;
  final String? mensajeServidor;
  final VoidCallback onReintentar;
  final VoidCallback? onAlternativa;

  const DialogoErrorServidor({
    super.key,
    this.codigoEstado,
    this.mensajeServidor,
    required this.onReintentar,
    this.onAlternativa,
  });

  @override
  Widget build(BuildContext context) {
    final mensaje = mensajeServidor ??
        'Ocurrió un error en el servidor. '
        'Por favor intenta nuevamente más tarde.';
    
    final codigoError = codigoEstado != null
        ? 'SERVER_${codigoEstado}'
        : 'SERVER_ERROR';
    
    return DialogoError(
      titulo: 'Error del servidor',
      mensaje: mensaje,
      codigoError: codigoError,
      onReintentar: onReintentar,
      onAceptar: onAlternativa,
      textoBoton: onAlternativa != null ? 'Volver' : 'Aceptar',
      mostrarDetalles: true,
    );
  }
}

/// Diálogo de error de autenticación
class DialogoErrorAutenticacion extends StatelessWidget {
  final String? tipoError;
  final VoidCallback onReintentar;
  final VoidCallback? onRecuperarContrasena;

  const DialogoErrorAutenticacion({
    super.key,
    this.tipoError,
    required this.onReintentar,
    this.onRecuperarContrasena,
  });

  @override
  Widget build(BuildContext context) {
    String titulo;
    String mensaje;
    
    switch (tipoError) {
      case 'CREDENCIALES_INVALIDAS':
        titulo = 'Credenciales incorrectas';
        mensaje = 'El correo o la contraseña son incorrectos. '
            'Verifica tus datos e intenta nuevamente.';
        break;
      case 'CUENTA_BLOQUEADA':
        titulo = 'Cuenta bloqueada';
        mensaje = 'Tu cuenta ha sido bloqueada por seguridad. '
            'Contacta con soporte para más información.';
        break;
      case 'SESION_EXPIRADA':
        titulo = 'Sesión expirada';
        mensaje = 'Tu sesión ha expirado. '
            'Por favor inicia sesión nuevamente.';
        break;
      default:
        titulo = 'Error de autenticación';
        mensaje = 'No se pudo completar la autenticación. '
            'Por favor intenta nuevamente.';
    }
    
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icono
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFFFEF3C7),
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFFBBF24),
                  width: 2,
                ),
              ),
              child: const Icon(
                Icons.warning_amber_rounded,
                color: Color(0xFFD97706),
                size: 30,
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Título
            Text(
              titulo,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111418),
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 8),
            
            // Mensaje
            Text(
              mensaje,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 24),
            
            // Botones de acción
            Column(
              children: [
                if (tipoError == 'CREDENCIALES_INVALIDAS' &&
                    onRecuperarContrasena != null) ...[
                  SizedBox(
                    width: double.infinity,
                    child: BotonPrimario(
                      texto: 'Recuperar contraseña',
                      onPressed: () {
                        Navigator.of(context).pop();
                        onRecuperarContrasena!();
                      },
                      borderRadius: 12,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                
                Row(
                  children: [
                    if (tipoError != 'CUENTA_BLOQUEADA') ...[
                      Expanded(
                        child: BotonSecundario(
                          texto: 'Reintentar',
                          onPressed: () {
                            Navigator.of(context).pop();
                            onReintentar();
                          },
                          borderRadius: 12,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    
                    Expanded(
                      child: BotonPrimario(
                        texto: tipoError == 'SESION_EXPIRADA'
                            ? 'Iniciar sesión'
                            : 'Aceptar',
                        onPressed: () => Navigator.of(context).pop(),
                        borderRadius: 12,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Helper para mostrar diálogos de error
class DialogoErrorHelper {
  /// Muestra diálogo de error genérico
  static Future<void> mostrarError({
    required BuildContext context,
    required String titulo,
    required String mensaje,
    String? codigoError,
    VoidCallback? onAceptar,
    VoidCallback? onReintentar,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => DialogoError(
        titulo: titulo,
        mensaje: mensaje,
        codigoError: codigoError,
        onAceptar: onAceptar,
        onReintentar: onReintentar,
      ),
    );
  }

  /// Muestra diálogo de error de conexión
  static Future<void> mostrarErrorConexion({
    required BuildContext context,
    required VoidCallback onReintentar,
    VoidCallback? onAlternativa,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => DialogoErrorConexion(
        onReintentar: onReintentar,
        onAlternativa: onAlternativa,
      ),
    );
  }

  /// Muestra diálogo de error del servidor
  static Future<void> mostrarErrorServidor({
    required BuildContext context,
    int? codigoEstado,
    String? mensajeServidor,
    required VoidCallback onReintentar,
    VoidCallback? onAlternativa,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => DialogoErrorServidor(
        codigoEstado: codigoEstado,
        mensajeServidor: mensajeServidor,
        onReintentar: onReintentar,
        onAlternativa: onAlternativa,
      ),
    );
  }

  /// Muestra diálogo de error de autenticación
  static Future<void> mostrarErrorAutenticacion({
    required BuildContext context,
    String? tipoError,
    required VoidCallback onReintentar,
    VoidCallback? onRecuperarContrasena,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => DialogoErrorAutenticacion(
        tipoError: tipoError,
        onReintentar: onReintentar,
        onRecuperarContrasena: onRecuperarContrasena,
      ),
    );
  }

  /// Muestra diálogo de error inesperado
  static Future<void> mostrarErrorInesperado({
    required BuildContext context,
    Object? error,
    StackTrace? stackTrace,
    VoidCallback? onReintentar,
  }) async {
    Logger.error('Error inesperado', error, stackTrace);
    
    await mostrarError(
      context: context,
      titulo: 'Error inesperado',
      mensaje: 'Ocurrió un error inesperado. '
          'Por favor intenta nuevamente o contacta con soporte.',
      codigoError: 'UNEXPECTED_ERROR',
      onReintentar: onReintentar,
    );
  }

  /// Muestra diálogo de error de permisos
  static Future<void> mostrarErrorPermisos({
    required BuildContext context,
    required String permiso,
    VoidCallback? onConfiguracion,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Permiso requerido'),
        content: Text(
          'La aplicación necesita permisos de $permiso para funcionar correctamente. '
          'Por favor habilita el permiso en la configuración del dispositivo.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          if (onConfiguracion != null)
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                onConfiguracion();
              },
              child: const Text('Abrir configuración'),
            ),
        ],
      ),
    );
  }
}