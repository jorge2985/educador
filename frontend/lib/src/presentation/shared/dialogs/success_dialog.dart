// Diálogos para mostrar mensajes de éxito al usuario
// Refuerza acciones positivas y proporciona retroalimentación

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../../../core/widgets/custom_button.dart';
import '../../../../core/utils/logger.dart';

/// Diálogo de éxito estándar
class DialogoExito extends StatelessWidget {
  final String titulo;
  final String mensaje;
  final String textoBoton;
  final VoidCallback? onAceptar;
  final VoidCallback? onAccionSecundaria;
  final String? textoAccionSecundaria;
  final IconData? icono;
  final Color colorIcono;
  final bool mostrarAnimacion;

  const DialogoExito({
    super.key,
    required this.titulo,
    required this.mensaje,
    this.textoBoton = 'Continuar',
    this.onAceptar,
    this.onAccionSecundaria,
    this.textoAccionSecundaria,
    this.icono,
    this.colorIcono = const Color(0xFF10B981),
    this.mostrarAnimacion = true,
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
            // Animación o icono de éxito
            if (mostrarAnimacion)
              SizedBox(
                height: 120,
                child: Lottie.asset(
                  'assets/lottie/success.json',
                  fit: BoxFit.contain,
                ),
              )
            else
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: colorIcono.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icono ?? Icons.check_circle_outline_rounded,
                  color: colorIcono,
                  size: 40,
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
                // Botón principal
                SizedBox(
                  width: double.infinity,
                  child: BotonPrimario(
                    texto: textoBoton,
                    onPressed: () {
                      Navigator.of(context).pop();
                      onAceptar?.call();
                    },
                    colorFondo: colorIcono,
                    borderRadius: 12,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
                
                // Botón secundario (opcional)
                if (onAccionSecundaria != null && textoAccionSecundaria != null) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: BotonSecundario(
                      texto: textoAccionSecundaria!,
                      onPressed: () {
                        Navigator.of(context).pop();
                        onAccionSecundaria!();
                      },
                      borderRadius: 12,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Diálogo de éxito con progreso
class DialogoExitoConProgreso extends StatelessWidget {
  final String titulo;
  final String mensaje;
  final double progreso;
  final String? textoProgreso;
  final String textoBoton;
  final VoidCallback onAceptar;

  const DialogoExitoConProgreso({
    super.key,
    required this.titulo,
    required this.mensaje,
    required this.progreso,
    this.textoProgreso,
    this.textoBoton = 'Continuar',
    required this.onAceptar,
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
            // Icono de éxito
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.workspace_premium_outlined,
                color: Color(0xFF10B981),
                size: 40,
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
            
            const SizedBox(height: 20),
            
            // Indicador de progreso
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Progreso del nivel',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF111418),
                      ),
                    ),
                    Text(
                      textoProgreso ?? '${(progreso * 100).toInt()}%',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF10B981),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 8),
                
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progreso,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF10B981),
                    ),
                    minHeight: 8,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Botón de acción
            SizedBox(
              width: double.infinity,
              child: BotonPrimario(
                texto: textoBoton,
                onPressed: () {
                  Navigator.of(context).pop();
                  onAceptar();
                },
                colorFondo: const Color(0xFF10B981),
                borderRadius: 12,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Diálogo de logro desbloqueado
class DialogoLogro extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final IconData icono;
  final Color colorIcono;
  final int puntosXP;
  final String textoBoton;
  final VoidCallback onAceptar;

  const DialogoLogro({
    super.key,
    required this.titulo,
    required this.descripcion,
    this.icono = Icons.workspace_premium_outlined,
    this.colorIcono = const Color(0xFFF59E0B),
    this.puntosXP = 50,
    this.textoBoton = '¡Genial!',
    required this.onAceptar,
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
            // Medalla/icono del logro
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    colorIcono.withOpacity(0.3),
                    colorIcono.withOpacity(0.1),
                  ],
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icono,
                color: colorIcono,
                size: 60,
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Título del logro
            Text(
              '¡Logro desbloqueado!',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: colorIcono,
                letterSpacing: 1,
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Nombre del logro
            Text(
              titulo,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111418),
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 8),
            
            // Descripción
            Text(
              descripcion,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 16),
            
            // Puntos XP
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: colorIcono.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: colorIcono.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.workspace_premium_outlined,
                    color: colorIcono,
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '+$puntosXP XP',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: colorIcono,
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Botón de acción
            SizedBox(
              width: double.infinity,
              child: BotonPrimario(
                texto: textoBoton,
                onPressed: () {
                  Navigator.of(context).pop();
                  onAceptar();
                },
                colorFondo: colorIcono,
                borderRadius: 12,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Diálogo de nivel completado
class DialogoNivelCompletado extends StatelessWidget {
  final int numeroNivel;
  final String nombreNivel;
  final int puntosGanados;
  final double tiempo;
  final String textoBoton;
  final VoidCallback onContinuar;

  const DialogoNivelCompletado({
    super.key,
    required this.numeroNivel,
    required this.nombreNivel,
    this.puntosGanados = 100,
    this.tiempo = 45.5,
    this.textoBoton = 'Continuar al siguiente nivel',
    required this.onContinuar,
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
            // Animación de confeti (simulada)
            Container(
              height: 120,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFF59E0B).withOpacity(0.2),
                    const Color(0xFF10B981).withOpacity(0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.celebration_rounded,
                size: 60,
                color: Color(0xFFF59E0B),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Mensaje de felicitación
            const Text(
              '¡Felicidades!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFFF59E0B),
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Detalles del nivel completado
            Text(
              'Nivel $numeroNivel completado',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111418),
              ),
            ),
            
            const SizedBox(height: 4),
            
            Text(
              nombreNivel,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 20),
            
            // Estadísticas del nivel
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildEstadisticaNivel(
                    icono: Icons.workspace_premium_outlined,
                    titulo: 'XP ganados',
                    valor: '+$puntosGanados',
                    color: const Color(0xFFF59E0B),
                  ),
                  const SizedBox(height: 12),
                  _buildEstadisticaNivel(
                    icono: Icons.timer_outlined,
                    titulo: 'Tiempo promedio',
                    valor: '${tiempo.toStringAsFixed(1)} min',
                    color: const Color(0xFF3B82F6),
                  ),
                  const SizedBox(height: 12),
                  _buildEstadisticaNivel(
                    icono: Icons.star_outline,
                    titulo: 'Puntuación',
                    valor: 'A+',
                    color: const Color(0xFF10B981),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Botón para continuar
            SizedBox(
              width: double.infinity,
              child: BotonPrimario(
                texto: textoBoton,
                onPressed: () {
                  Navigator.of(context).pop();
                  onContinuar();
                },
                colorFondo: const Color(0xFF10B981),
                borderRadius: 12,
                padding: const EdgeInsets.symmetric(vertical: 16),
                icono: Icons.arrow_forward_rounded,
              ),
            ),
            
            const SizedBox(height: 12),
            
            // Botón para ver detalles
            TextButton(
              onPressed: () {
                Logger.debug('Ver detalles del nivel presionado');
                // TODO: Navegar a detalles del nivel
              },
              child: const Text(
                'Ver detalles del nivel',
                style: TextStyle(
                  color: Color(0xFF6B7280),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEstadisticaNivel({
    required IconData icono,
    required String titulo,
    required String valor,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icono,
            color: color,
            size: 20,
          ),
        ),
        
        const SizedBox(width: 12),
        
        Expanded(
          child: Text(
            titulo,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ),
        
        Text(
          valor,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}

/// Helper para mostrar diálogos de éxito
class DialogoExitoHelper {
  /// Muestra diálogo de éxito estándar
  static Future<void> mostrarExito({
    required BuildContext context,
    required String titulo,
    required String mensaje,
    String textoBoton = 'Continuar',
    VoidCallback? onAceptar,
    bool mostrarAnimacion = true,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => DialogoExito(
        titulo: titulo,
        mensaje: mensaje,
        textoBoton: textoBoton,
        onAceptar: onAceptar,
        mostrarAnimacion: mostrarAnimacion,
      ),
    );
  }

  /// Muestra diálogo de nivel completado
  static Future<void> mostrarNivelCompletado({
    required BuildContext context,
    required int numeroNivel,
    required String nombreNivel,
    required VoidCallback onContinuar,
    int puntosGanados = 100,
    double tiempo = 45.5,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => DialogoNivelCompletado(
        numeroNivel: numeroNivel,
        nombreNivel: nombreNivel,
        puntosGanados: puntosGanados,
        tiempo: tiempo,
        onContinuar: onContinuar,
      ),
    );
  }

  /// Muestra diálogo de logro desbloqueado
  static Future<void> mostrarLogro({
    required BuildContext context,
    required String titulo,
    required String descripcion,
    required VoidCallback onAceptar,
    int puntosXP = 50,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => DialogoLogro(
        titulo: titulo,
        descripcion: descripcion,
        puntosXP: puntosXP,
        onAceptar: onAceptar,
      ),
    );
  }

  /// Muestra diálogo de éxito con progreso
  static Future<void> mostrarExitoConProgreso({
    required BuildContext context,
    required String titulo,
    required String mensaje,
    required double progreso,
    required VoidCallback onAceptar,
    String? textoProgreso,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => DialogoExitoConProgreso(
        titulo: titulo,
        mensaje: mensaje,
        progreso: progreso,
        textoProgreso: textoProgreso,
        onAceptar: onAceptar,
      ),
    );
  }
}