// Página principal de aprendizaje - Lista de áreas de estudio disponibles
// Permite navegar a diferentes áreas educativas

import 'package:flutter/material.dart';

import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../routes/route_constants.dart';
import '../../../../core/utils/logger.dart';

class LearningHomePage extends StatelessWidget {
  const LearningHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Áreas de Aprendizaje'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Logger.debug('Búsqueda presionada');
              // TODO: Implementar búsqueda
            },
            tooltip: 'Buscar áreas',
          ),
        ],
      ),
      body: const _LearningHomeContent(),
    );
  }
}

class _LearningHomeContent extends StatelessWidget {
  const _LearningHomeContent();

  @override
  Widget build(BuildContext context) {
    // Por ahora, mostrar lista de ejemplo
    // TODO: Implementar con Bloc y datos reales
    
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Encabezado
        _buildEncabezado(),
        
        const SizedBox(height: 24),
        
        // Lista de áreas
        Column(
          children: [
            _buildTarjetaArea(
              context: context,
              id: '1',
              titulo: 'Lengua y Escritura Española',
              descripcion: 'Domina la gramática y el arte de escribir',
              icono: Icons.translate,
              color: const Color(0xFF8B5CF6),
              progreso: 0.6,
              nivelActual: 3,
              totalNiveles: 10,
            ),
            const SizedBox(height: 12),
            _buildTarjetaArea(
              context: context,
              id: '2',
              titulo: 'Álgebra',
              descripcion: 'Fundamentos de ecuaciones y variables',
              icono: Icons.functions,
              color: const Color(0xFF3B82F6),
              progreso: 0.4,
              nivelActual: 2,
              totalNiveles: 10,
            ),
            const SizedBox(height: 12),
            _buildTarjetaArea(
              context: context,
              id: '3',
              titulo: 'Matemáticas',
              descripcion: 'Aritmética y cálculo avanzado',
              icono: Icons.calculate,
              color: const Color(0xFF10B981),
              progreso: 0.2,
              nivelActual: 1,
              totalNiveles: 10,
            ),
            const SizedBox(height: 12),
            _buildTarjetaArea(
              context: context,
              id: '4',
              titulo: 'Geometría',
              descripcion: 'Formas, tamaños y propiedades espaciales',
              icono: Icons.category,
              color: const Color(0xFF06B6D4),
              progreso: 0.0,
              nivelActual: 0,
              totalNiveles: 10,
              bloqueado: true,
            ),
            const SizedBox(height: 12),
            _buildTarjetaArea(
              context: context,
              id: '5',
              titulo: 'Algoritmos',
              descripcion: 'Pasos lógicos para resolver problemas',
              icono: Icons.code,
              color: const Color(0xFF8B5CF6),
              progreso: 0.0,
              nivelActual: 0,
              totalNiveles: 10,
              bloqueado: true,
            ),
            const SizedBox(height: 12),
            _buildTarjetaArea(
              context: context,
              id: '6',
              titulo: 'Lógica Computacional',
              descripcion: 'Pensamiento estructurado para sistemas',
              icono: Icons.memory,
              color: const Color(0xFFEC4899),
              progreso: 0.0,
              nivelActual: 0,
              totalNiveles: 10,
              bloqueado: true,
            ),
          ],
        ),
        
        const SizedBox(height: 40),
      ],
    );
  }

  Widget _buildEncabezado() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Explora Áreas de Conocimiento',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111418),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Selecciona un área para comenzar o continuar tu aprendizaje. '
          'Cada área tiene 10 niveles progresivos.',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey.shade600,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 16),
        // Estadísticas rápidas
        Row(
          children: [
            _buildEstadisticaRapida(
              valor: '3',
              etiqueta: 'Áreas activas',
              color: const Color(0xFF137FEC),
            ),
            const SizedBox(width: 16),
            _buildEstadisticaRapida(
              valor: '6',
              etiqueta: 'Niveles completados',
              color: const Color(0xFF10B981),
            ),
            const SizedBox(width: 16),
            _buildEstadisticaRapida(
              valor: '35%',
              etiqueta: 'Progreso total',
              color: const Color(0xFF8B5CF6),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEstadisticaRapida({
    required String valor,
    required String etiqueta,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: color.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              valor,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              etiqueta,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTarjetaArea({
    required BuildContext context,
    required String id,
    required String titulo,
    required String descripcion,
    required IconData icono,
    required Color color,
    required double progreso,
    required int nivelActual,
    required int totalNiveles,
    bool bloqueado = false,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: bloqueado
            ? null
            : () {
                Navigator.of(context).pushNamed(
                  RouteConstants.areaDetail,
                  arguments: id,
                );
              },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Icono del área
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icono,
                  color: color,
                  size: 28,
                ),
              ),
              
              const SizedBox(width: 16),
              
              // Información del área
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            titulo,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: bloqueado
                                  ? Colors.grey.shade400
                                  : const Color(0xFF111418),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (bloqueado)
                          const Icon(
                            Icons.lock_outline,
                            size: 16,
                            color: Colors.grey,
                          ),
                      ],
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
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const SizedBox(height: 12),
                    
                    // Progreso y nivel
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              nivelActual > 0
                                  ? 'Nivel $nivelActual/$totalNiveles'
                                  : 'No iniciado',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: bloqueado
                                    ? Colors.grey.shade400
                                    : Colors.grey.shade700,
                              ),
                            ),
                            Text(
                              '${(progreso * 100).toInt()}%',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: bloqueado
                                    ? Colors.grey.shade400
                                    : color,
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 6),
                        
                        // Barra de progreso
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: progreso,
                            backgroundColor: Colors.grey.shade200,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              bloqueado ? Colors.grey.shade400 : color,
                            ),
                            minHeight: 6,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(width: 12),
              
              // Botón de acción
              Icon(
                Icons.chevron_right_rounded,
                color: bloqueado ? Colors.grey.shade400 : color,
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }
}