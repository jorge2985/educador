// Página de detalle de un área de aprendizaje específica
// Muestra niveles, progreso y estadísticas del área

import 'package:flutter/material.dart';

import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../routes/route_constants.dart';
import '../../../../core/utils/logger.dart';

class AreaDetailPage extends StatelessWidget {
  final String areaId;
  
  const AreaDetailPage({
    super.key,
    required this.areaId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // AppBar con imagen de fondo
          SliverAppBar(
            expandedHeight: 250,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'Área de Aprendizaje',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      _obtenerColorArea(areaId).withOpacity(0.8),
                      _obtenerColorArea(areaId),
                    ],
                  ),
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    SizedBox(height: 60),
                    Icon(
                      Icons.school_rounded,
                      size: 60,
                      color: Colors.white,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Lengua Española',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Dominio gramatical y expresión escrita',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.share_outlined),
                onPressed: () {
                  Logger.debug('Compartir área presionado');
                  // TODO: Implementar compartir
                },
                tooltip: 'Compartir',
              ),
              IconButton(
                icon: const Icon(Icons.bookmark_border),
                onPressed: () {
                  Logger.debug('Guardar área presionado');
                  // TODO: Implementar guardar/favoritos
                },
                tooltip: 'Guardar',
              ),
            ],
          ),

          // Contenido del área
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Estadísticas del área
                _buildEstadisticasArea(),
                
                const SizedBox(height: 24),
                
                // Descripción detallada
                _buildDescripcionArea(),
                
                const SizedBox(height: 24),
                
                // Lista de niveles
                _buildListaNiveles(),
                
                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
      
      // Botón flotante para comenzar/continuar
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navegar al siguiente nivel disponible
          _navegarAlSiguienteNivel(context);
        },
        backgroundColor: _obtenerColorArea(areaId),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.play_arrow_rounded),
        label: const Text('Continuar Aprendiendo'),
      ),
    );
  }

  Widget _buildEstadisticasArea() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Progreso general
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Progreso del Área',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111418),
                ),
              ),
              Text(
                '60% completado',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: _obtenerColorArea(areaId),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Barra de progreso principal
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: 0.6,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(
                _obtenerColorArea(areaId),
              ),
              minHeight: 12,
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Estadísticas detalladas
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildEstadisticaItem(
                icono: Icons.check_circle_outline,
                valor: '3',
                etiqueta: 'Niveles\ncompletados',
                color: const Color(0xFF10B981),
              ),
              _buildEstadisticaItem(
                icono: Icons.timer_outlined,
                valor: '8h 30m',
                etiqueta: 'Tiempo\nde estudio',
                color: const Color(0xFF3B82F6),
              ),
              _buildEstadisticaItem(
                icono: Icons.workspace_premium_outlined,
                valor: '450',
                etiqueta: 'XP\nganados',
                color: const Color(0xFFF59E0B),
              ),
              _buildEstadisticaItem(
                icono: Icons.assignment_turned_in_outlined,
                valor: '24',
                etiqueta: 'Evaluaciones\naprobadas',
                color: const Color(0xFF8B5CF6),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEstadisticaItem({
    required IconData icono,
    required String valor,
    required String etiqueta,
    required Color color,
  }) {
    return Column(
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
        const SizedBox(height: 8),
        Text(
          valor,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111418),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          etiqueta,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey.shade600,
            height: 1.2,
          ),
        ),
      ],
    );
  }

  Widget _buildDescripcionArea() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Acerca de esta área',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111418),
          ),
        ),
        
        const SizedBox(height: 12),
        
        Text(
          'Domina el español desde los fundamentos básicos hasta el nivel doctoral. '
          'Esta ruta cubre gramática, ortografía, redacción, análisis literario '
          'y habilidades avanzadas de comunicación escrita.',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade700,
            height: 1.6,
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Objetivos de aprendizaje
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Objetivos de aprendizaje:',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 8),
            _buildItemObjetivo('Dominio de reglas gramaticales y ortográficas'),
            _buildItemObjetivo('Desarrollo de habilidades de redacción avanzada'),
            _buildItemObjetivo('Análisis crítico de textos literarios'),
            _buildItemObjetivo('Comunicación efectiva en contextos académicos'),
          ],
        ),
      ],
    );
  }

  Widget _buildItemObjetivo(String texto) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            size: 16,
            color: _obtenerColorArea(areaId),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              texto,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListaNiveles() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Niveles de Aprendizaje',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111418),
          ),
        ),
        
        const SizedBox(height: 8),
        
        Text(
          'Completa cada nivel para desbloquear el siguiente. '
          'Cada nivel contiene 10 etapas con teoría y práctica.',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Lista de niveles
        Column(
          children: [
            _buildTarjetaNivel(
              numero: 1,
              titulo: 'Fundamentos',
              descripcion: 'Ortografía y gramática básica',
              completado: true,
              progreso: 1.0,
            ),
            _buildTarjetaNivel(
              numero: 2,
              titulo: 'Gramática Intermedia',
              descripcion: 'Estructuras complejas y sintaxis',
              completado: true,
              progreso: 1.0,
            ),
            _buildTarjetaNivel(
              numero: 3,
              titulo: 'Sintaxis Avanzada',
              descripcion: 'Análisis de oraciones complejas',
              activo: true,
              progreso: 0.6,
            ),
            _buildTarjetaNivel(
              numero: 4,
              titulo: 'Estilística y Retórica',
              descripcion: 'Técnicas de escritura persuasiva',
              bloqueado: false,
              progreso: 0.0,
            ),
            _buildTarjetaNivel(
              numero: 5,
              titulo: 'Análisis Literario',
              descripcion: 'Interpretación de obras literarias',
              bloqueado: true,
              progreso: 0.0,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTarjetaNivel({
    required int numero,
    required String titulo,
    required String descripcion,
    bool completado = false,
    bool activo = false,
    bool bloqueado = false,
    double progreso = 0.0,
  }) {
    Color color;
    Color colorFondo;
    IconData icono;
    
    if (completado) {
      color = const Color(0xFF10B981);
      colorFondo = const Color(0xFF10B981).withOpacity(0.1);
      icono = Icons.check_circle;
    } else if (activo) {
      color = _obtenerColorArea(areaId);
      colorFondo = _obtenerColorArea(areaId).withOpacity(0.1);
      icono = Icons.play_circle_outline;
    } else if (bloqueado) {
      color = Colors.grey.shade400;
      colorFondo = Colors.grey.shade100;
      icono = Icons.lock_outline;
    } else {
      color = Colors.grey.shade600;
      colorFondo = Colors.grey.shade50;
      icono = Icons.circle_outlined;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // Número e icono
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: colorFondo,
                shape: BoxShape.circle,
                border: Border.all(
                  color: color,
                  width: 2,
                ),
              ),
              child: Center(
                child: completado
                    ? Icon(icono, color: color, size: 24)
                    : Text(
                        numero.toString(),
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
              ),
            ),
            
            const SizedBox(width: 16),
            
            // Información del nivel
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nivel $numero: $titulo',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: bloqueado
                          ? Colors.grey.shade400
                          : const Color(0xFF111418),
                    ),
                  ),
                  
                  const SizedBox(height: 4),
                  
                  Text(
                    descripcion,
                    style: TextStyle(
                      fontSize: 14,
                      color: bloqueado
                          ? Colors.grey.shade400
                          : Colors.grey.shade600,
                    ),
                  ),
                  
                  if (activo || progreso > 0) ...[
                    const SizedBox(height: 8),
                    
                    // Barra de progreso del nivel
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: progreso,
                              backgroundColor: Colors.grey.shade200,
                              valueColor: AlwaysStoppedAnimation<Color>(color),
                              minHeight: 6,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${(progreso * 100).toInt()}%',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: color,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            
            const SizedBox(width: 12),
            
            // Botón de acción
            IconButton(
              onPressed: bloqueado
                  ? null
                  : () {
                      _navegarAlNivel(context, numero);
                    },
              icon: Icon(
                Icons.arrow_forward_ios_rounded,
                color: bloqueado ? Colors.grey.shade400 : color,
                size: 20,
              ),
              tooltip: completado
                  ? 'Ver repaso'
                  : activo
                      ? 'Continuar'
                      : bloqueado
                          ? 'Bloqueado'
                          : 'Comenzar',
            ),
          ],
        ),
      ),
    );
  }

  void _navegarAlSiguienteNivel(BuildContext context) {
    // Navegar al siguiente nivel disponible (en este caso nivel 3)
    Navigator.of(context).pushNamed(
      RouteConstants.levelDetail,
      arguments: {'areaId': areaId, 'levelId': '3'},
    );
  }

  void _navegarAlNivel(BuildContext context, int numeroNivel) {
    Navigator.of(context).pushNamed(
      RouteConstants.levelDetail,
      arguments: {'areaId': areaId, 'levelId': numeroNivel.toString()},
    );
  }

  Color _obtenerColorArea(String id) {
    // Mapeo de colores por área
    final colores = {
      '1': const Color(0xFF8B5CF6), // Lengua
      '2': const Color(0xFF3B82F6), // Álgebra
      '3': const Color(0xFF10B981), // Matemáticas
      '4': const Color(0xFF06B6D4), // Geometría
      '5': const Color(0xFF8B5CF6), // Algoritmos
      '6': const Color(0xFFEC4899), // Lógica
    };
    
    return colores[id] ?? const Color(0xFF137FEC);
  }
}