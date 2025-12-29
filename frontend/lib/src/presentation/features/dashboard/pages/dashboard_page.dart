// Página principal del dashboard después del login
// Muestra resumen de progreso, rutas activas y estadísticas

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/error_widget.dart';
import '../../../routes/route_constants.dart';
import '../../../../core/utils/logger.dart';

// TODO: Importar blocs cuando estén creados
// import '../bloc/dashboard_bloc.dart';
// import '../bloc/dashboard_event.dart';
// import '../bloc/dashboard_state.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // TODO: Reemplazar con BlocProvider real
      // body: BlocProvider(
      //   create: (context) => DashboardBloc()..add(CargarDashboardEvent()),
      //   child: const _DashboardContent(),
      // ),
      body: const _DashboardContent(),
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent();

  @override
  Widget build(BuildContext context) {
    // TODO: Implementar con BlocBuilder real
    // return BlocBuilder<DashboardBloc, DashboardState>(
    //   builder: (context, state) {
    //     if (state is DashboardCargando) {
    //       return const Center(child: LoadingCircular());
    //     } else if (state is DashboardError) {
    //       return WidgetError(
    //         titulo: 'Error al cargar dashboard',
    //         mensaje: state.mensajeError,
    //         onReintentar: () => context.read<DashboardBloc>().add(CargarDashboardEvent()),
    //       );
    //     } else if (state is DashboardCargado) {
    //       return _buildContenido(context, state);
    //     }
    //     return const SizedBox.shrink();
    //   },
    // );

    // Por ahora, mostrar contenido de ejemplo
    return _buildContenidoEjemplo(context);
  }

  Widget _buildContenidoEjemplo(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // AppBar personalizado
        SliverAppBar(
          expandedHeight: 200,
          floating: false,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            title: const Text(
              'Mi Dashboard',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF137FEC),
                    Color(0xFF0EA5E9),
                  ],
                ),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(height: 60),
                  // Avatar y nombre de usuario
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: Color(0xFF137FEC),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Hola, Estudiante',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Continúa tu aprendizaje',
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
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () {
                Logger.debug('Notificaciones presionado');
                // TODO: Navegar a notificaciones
              },
              tooltip: 'Notificaciones',
            ),
            IconButton(
              icon: const Icon(Icons.settings_outlined),
              onPressed: () {
                Navigator.of(context).pushNamed(RouteConstants.settings);
              },
              tooltip: 'Configuración',
            ),
          ],
        ),

        // Contenido del dashboard
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // Sección de estadísticas rápidas
              _buildSeccionEstadisticas(),
              
              const SizedBox(height: 24),
              
              // Sección de progreso
              _buildSeccionProgreso(),
              
              const SizedBox(height: 24),
              
              // Sección de rutas activas
              _buildSeccionRutasActivas(),
              
              const SizedBox(height: 24),
              
              // Sección de próximas evaluaciones
              _buildSeccionProximasEvaluaciones(),
              
              const SizedBox(height: 40),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildSeccionEstadisticas() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tu Progreso Hoy',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111418),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            // Tarjeta de tiempo de estudio
            Expanded(
              child: _buildTarjetaEstadistica(
                icono: Icons.timer_outlined,
                valor: '45 min',
                etiqueta: 'Tiempo de estudio',
                color: const Color(0xFF3B82F6),
              ),
            ),
            const SizedBox(width: 12),
            // Tarjeta de unidades completadas
            Expanded(
              child: _buildTarjetaEstadistica(
                icono: Icons.check_circle_outline,
                valor: '3',
                etiqueta: 'Unidades completadas',
                color: const Color(0xFF10B981),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            // Tarjeta de racha
            Expanded(
              child: _buildTarjetaEstadistica(
                icono: Icons.local_fire_department_outlined,
                valor: '5 días',
                etiqueta: 'Racha actual',
                color: const Color(0xFFF59E0B),
              ),
            ),
            const SizedBox(width: 12),
            // Tarjeta de XP
            Expanded(
              child: _buildTarjetaEstadistica(
                icono: Icons.workspace_premium_outlined,
                valor: '150',
                etiqueta: 'XP ganados',
                color: const Color(0xFF8B5CF6),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTarjetaEstadistica({
    required IconData icono,
    required String valor,
    required String etiqueta,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: Colors.grey.shade100,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icono,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            valor,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111418),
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
    );
  }

  Widget _buildSeccionProgreso() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Progreso General',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111418),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              // Barra de progreso
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '35% completado',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111418),
                    ),
                  ),
                  Text(
                    '350/1000 XP',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Barra de progreso visual
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: 0.35,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFF137FEC),
                  ),
                  minHeight: 8,
                ),
              ),
              const SizedBox(height: 16),
              // Niveles desbloqueados
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildIndicadorNivel(
                    numero: 1,
                    completado: true,
                    etiqueta: 'Básico',
                  ),
                  _buildIndicadorNivel(
                    numero: 2,
                    completado: true,
                    etiqueta: 'Intermedio',
                  ),
                  _buildIndicadorNivel(
                    numero: 3,
                    activo: true,
                    etiqueta: 'Actual',
                  ),
                  _buildIndicadorNivel(
                    numero: 4,
                    etiqueta: 'Siguiente',
                  ),
                  _buildIndicadorNivel(
                    numero: 5,
                    etiqueta: 'Próximo',
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSeccionRutasActivas() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Tus Rutas Activas',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF111418),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pushNamed(RouteConstants.learning);
              },
              child: const Text(
                'Ver todas',
                style: TextStyle(
                  color: Color(0xFF137FEC),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Lista de rutas activas
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildTarjetaRuta(
                titulo: 'Lengua Española',
                subtitulo: 'Nivel 3 • 60% completado',
                color: const Color(0xFF8B5CF6),
                progreso: 0.6,
                onTap: () {
                  Logger.debug('Ruta de Lengua seleccionada');
                  // TODO: Navegar a detalle de ruta
                },
              ),
              const SizedBox(width: 12),
              _buildTarjetaRuta(
                titulo: 'Álgebra',
                subtitulo: 'Nivel 2 • 40% completado',
                color: const Color(0xFF3B82F6),
                progreso: 0.4,
                onTap: () {
                  Logger.debug('Ruta de Álgebra seleccionada');
                },
              ),
              const SizedBox(width: 12),
              _buildTarjetaRuta(
                titulo: 'Programación',
                subtitulo: 'Nivel 1 • 20% completado',
                color: const Color(0xFF10B981),
                progreso: 0.2,
                onTap: () {
                  Logger.debug('Ruta de Programación seleccionada');
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTarjetaRuta({
    required String titulo,
    required String subtitulo,
    required Color color,
    required double progreso,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
          border: Border.all(
            color: Colors.grey.shade100,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icono y título
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.school_outlined,
                    color: color,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    titulo,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF111418),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Subtítulo
            Text(
              subtitulo,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 12),
            // Barra de progreso
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progreso,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(color),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 8),
            // Botón de continuar
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Continuar',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: color,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSeccionProximasEvaluaciones() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Próximas Evaluaciones',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF111418),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildItemEvaluacion(
                titulo: 'Evaluación Final: Geometría',
                fecha: 'Hoy, 15:00',
                estado: 'Pendiente',
                colorEstado: const Color(0xFFF59E0B),
              ),
              const Divider(height: 24),
              _buildItemEvaluacion(
                titulo: 'Quiz: Lógica Computacional',
                fecha: 'Mañana, 10:00',
                estado: 'Programado',
                colorEstado: const Color(0xFF3B82F6),
              ),
              const Divider(height: 24),
              _buildItemEvaluacion(
                titulo: 'Examen: Historia Mundial',
                fecha: 'En 2 días',
                estado: 'Por preparar',
                colorEstado: const Color(0xFF6B7280),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildItemEvaluacion({
    required String titulo,
    required String fecha,
    required String estado,
    required Color colorEstado,
  }) {
    return Row(
      children: [
        // Icono de evaluación
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF137FEC).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.assignment_outlined,
            color: Color(0xFF137FEC),
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        // Información
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF111418),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                fecha,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
        // Estado
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: colorEstado.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            estado,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: colorEstado,
            ),
          ),
        ),
      ],
    );
  }
}

// Widget auxiliar para indicador de nivel
class _buildIndicadorNivel extends StatelessWidget {
  final int numero;
  final bool completado;
  final bool activo;
  final String etiqueta;

  const _buildIndicadorNivel({
    required this.numero,
    this.completado = false,
    this.activo = false,
    required this.etiqueta,
  });

  @override
  Widget build(BuildContext context) {
    Color color;
    Color colorFondo;
    
    if (completado) {
      color = const Color(0xFF10B981);
      colorFondo = const Color(0xFF10B981).withOpacity(0.1);
    } else if (activo) {
      color = const Color(0xFF137FEC);
      colorFondo = const Color(0xFF137FEC).withOpacity(0.1);
    } else {
      color = Colors.grey.shade400;
      colorFondo = Colors.grey.shade100;
    }

    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: colorFondo,
            shape: BoxShape.circle,
            border: Border.all(
              color: color,
              width: activo ? 2 : 1,
            ),
          ),
          child: Center(
            child: Text(
              numero.toString(),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          etiqueta,
          style: TextStyle(
            fontSize: 10,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}