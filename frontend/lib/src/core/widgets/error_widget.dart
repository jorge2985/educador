// Widgets para manejo y visualización de errores
// Proporciona una experiencia de usuario consistente cuando ocurren errores

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Widget para mostrar errores de forma elegante
class WidgetError extends StatelessWidget {
  final String titulo;
  final String mensaje;
  final IconData icono;
  final Color colorIcono;
  final VoidCallback? onReintentar;
  final VoidCallback? onAlternativa;
  final String? textoBotonReintentar;
  final String? textoBotonAlternativa;

  const WidgetError({
    super.key,
    required this.titulo,
    required this.mensaje,
    this.icono = Icons.error_outline_rounded,
    this.colorIcono = const Color(0xFFEF4444),
    this.onReintentar,
    this.onAlternativa,
    this.textoBotonReintentar = 'Reintentar',
    this.textoBotonAlternativa = 'Volver',
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icono de error
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: colorIcono.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icono,
                size: 40,
                color: colorIcono,
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Título del error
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
            
            // Mensaje descriptivo
            Text(
              mensaje,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 32),
            
            // Botones de acción
            Column(
              children: [
                if (onReintentar != null)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onReintentar,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF137FEC),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        textoBotonReintentar!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                
                if (onReintentar != null && onAlternativa != null)
                  const SizedBox(height: 12),
                
                if (onAlternativa != null)
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: onAlternativa,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: const BorderSide(color: Color(0xFFD1D5DB)),
                      ),
                      child: Text(
                        textoBotonAlternativa!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF374151),
                        ),
                      ),
                    ),
                  ),
                
                // Botón para copiar detalles del error (solo en desarrollo)
                if (onReintentar == null && onAlternativa == null)
                  TextButton(
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: '$titulo\n$mensaje'));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Error copiado al portapapeles'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    child: const Text(
                      'Copiar detalles',
                      style: TextStyle(
                        color: Color(0xFF137FEC),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget para errores de conexión a internet
class WidgetErrorConexion extends StatelessWidget {
  final VoidCallback onReintentar;
  
  const WidgetErrorConexion({
    super.key,
    required this.onReintentar,
  });

  @override
  Widget build(BuildContext context) {
    return WidgetError(
      titulo: 'Sin conexión',
      mensaje: 'No hay conexión a internet disponible. '
          'Verifica tu conexión e intenta nuevamente.',
      icono: Icons.wifi_off_rounded,
      colorIcono: const Color(0xFFF59E0B),
      onReintentar: onReintentar,
      textoBotonReintentar: 'Reintentar conexión',
    );
  }
}

/// Widget para errores de servidor
class WidgetErrorServidor extends StatelessWidget {
  final VoidCallback onReintentar;
  final int? codigoError;
  
  const WidgetErrorServidor({
    super.key,
    required this.onReintentar,
    this.codigoError,
  });

  @override
  Widget build(BuildContext context) {
    final mensaje = codigoError != null
        ? 'Error del servidor (Código: $codigoError). '
            'Por favor intenta nuevamente más tarde.'
        : 'Ocurrió un error en el servidor. '
            'Por favor intenta nuevamente más tarde.';
    
    return WidgetError(
      titulo: 'Error del servidor',
      mensaje: mensaje,
      icono: Icons.cloud_off_rounded,
      colorIcono: const Color(0xFFDC2626),
      onReintentar: onReintentar,
      onAlternativa: () => Navigator.of(context).pop(),
      textoBotonReintentar: 'Reintentar',
      textoBotonAlternativa: 'Volver',
    );
  }
}

/// Widget para contenido no encontrado
class WidgetNoEncontrado extends StatelessWidget {
  final String titulo;
  final String mensaje;
  final VoidCallback? onAccion;
  final String? textoBotonAccion;

  const WidgetNoEncontrado({
    super.key,
    this.titulo = 'Contenido no encontrado',
    this.mensaje = 'El contenido que buscas no está disponible '
        'o ha sido movido.',
    this.onAccion,
    this.textoBotonAccion = 'Volver al inicio',
  });

  @override
  Widget build(BuildContext context) {
    return WidgetError(
      titulo: titulo,
      mensaje: mensaje,
      icono: Icons.search_off_rounded,
      colorIcono: const Color(0xFF6B7280),
      onReintentar: onAccion,
      textoBotonReintentar: textoBotonAccion,
    );
  }
}

/// Widget para pantalla vacía (sin contenido)
class WidgetVacio extends StatelessWidget {
  final String titulo;
  final String mensaje;
  final IconData icono;
  final Color colorIcono;
  final VoidCallback? onAccion;
  final String? textoBotonAccion;

  const WidgetVacio({
    super.key,
    this.titulo = 'No hay contenido',
    this.mensaje = 'Aún no hay contenido disponible en esta sección.',
    this.icono = Icons.inbox_rounded,
    this.colorIcono = const Color(0xFF9CA3AF),
    this.onAccion,
    this.textoBotonAccion = 'Explorar contenido',
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icono ilustrativo
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: colorIcono.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icono,
                size: 48,
                color: colorIcono,
              ),
            ),
            
            const SizedBox(height: 24),
            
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
            
            // Mensaje descriptivo
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                mensaje,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            
            if (onAccion != null) ...[
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: onAccion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF137FEC),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(textoBotonAccion!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Mixin para manejar errores en widgets
mixin ManejoErroresMixin<T extends StatefulWidget> on State<T> {
  String? _mensajeError;
  bool _mostrarError = false;

  String? get mensajeError => _mensajeError;
  bool get mostrarError => _mostrarError;

  void mostrarMensajeError(String mensaje) {
    setState(() {
      _mensajeError = mensaje;
      _mostrarError = true;
    });
    
    // Ocultar automáticamente después de 5 segundos
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        setState(() {
          _mostrarError = false;
        });
      }
    });
  }

  void ocultarError() {
    setState(() {
      _mostrarError = false;
      _mensajeError = null;
    });
  }

  void limpiarError() {
    _mensajeError = null;
    _mostrarError = false;
  }

  Widget construirContenidoConError(
    Widget contenido, {
    Widget? widgetErrorPersonalizado,
  }) {
    if (_mostrarError && _mensajeError != null) {
      return Stack(
        children: [
          contenido,
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: widgetErrorPersonalizado ??
                _construirBannerError(_mensajeError!),
          ),
        ],
      );
    }
    return contenido;
  }

  Widget _construirBannerError(String mensaje) {
    return Material(
      elevation: 4,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFFEF2F2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFFECACA)),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: Color(0xFFDC2626),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                mensaje,
                style: const TextStyle(
                  color: Color(0xFF7F1D1D),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              onPressed: ocultarError,
              color: const Color(0xFFDC2626),
            ),
          ],
        ),
      ),
    );
  }
}