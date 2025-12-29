// Página de perfil del usuario
// Muestra información personal, progreso y configuraciones

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../routes/route_constants.dart';
import '../../../features/auth/bloc/auth_bloc.dart';
import '../../../features/auth/bloc/auth_event.dart';
import '../../../../core/utils/logger.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<AuthBloc, dynamic>(
        // TODO: Reemplazar con el tipo correcto cuando AuthBloc esté implementado
        builder: (context, estado) {
          // Por ahora, mostrar contenido de ejemplo
          return _buildContenidoEjemplo(context);
        },
      ),
    );
  }

  Widget _buildContenidoEjemplo(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // AppBar con información del usuario
        SliverAppBar(
          expandedHeight: 200,
          floating: false,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            title: const Text(
              'Mi Perfil',
              style: TextStyle(
                fontSize: 18,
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
                  // Avatar del usuario
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 60,
                      color: Color(0xFF137FEC),
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Juan Pérez',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Estudiante • Nivel 3',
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
              icon: const Icon(Icons.edit_outlined),
              onPressed: () {
                Logger.debug('Editar perfil presionado');
                // TODO: Navegar a edición de perfil
              },
              tooltip: 'Editar perfil',
            ),
          ],
        ),

        // Contenido del perfil
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // Sección de estadísticas
              _buildSeccionEstadisticas(),
              
              const SizedBox(height: 24),
              
              // Sección de información personal
              _buildSeccionInformacionPersonal(),
              
              const SizedBox(height: 24),
              
              // Sección de suscripción
              _buildSeccionSuscripcion(),
              
              const SizedBox(height: 24),
              
              // Sección de configuración
              _buildSeccionConfiguracion(),
              
              const SizedBox(height: 24),
              
              // Botón de cerrar sesión
              _buildBotonCerrarSesion(context),
              
              const SizedBox(height: 40),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildSeccionEstadisticas() {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Mis Estadísticas',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111418),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Estadísticas en grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 2.5,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              _buildItemEstadistica(
                icono: Icons.school_outlined,
                valor: '3',
                etiqueta: 'Áreas activas',
                color: const Color(0xFF8B5CF6),
              ),
              _buildItemEstadistica(
                icono: Icons.workspace_premium_outlined,
                valor: '450',
                etiqueta: 'XP totales',
                color: const Color(0xFFF59E0B),
              ),
              _buildItemEstadistica(
                icono: Icons.timer_outlined,
                valor: '24h 30m',
                etiqueta: 'Tiempo total',
                color: const Color(0xFF3B82F6),
              ),
              _buildItemEstadistica(
                icono: Icons.assignment_turned_in_outlined,
                valor: '86%',
                etiqueta: 'Tasa de éxito',
                color: const Color(0xFF10B981),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Progreso general
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Progreso general',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111418),
                    ),
                  ),
                  Text(
                    '35%',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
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
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItemEstadistica({
    required IconData icono,
    required String valor,
    required String etiqueta,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icono,
              color: Colors.white,
              size: 16,
            ),
          ),
          
          const SizedBox(width: 12),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  valor,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111418),
                  ),
                ),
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
        ],
      ),
    );
  }

  Widget _buildSeccionInformacionPersonal() {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Información Personal',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111418),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Lista de información
          Column(
            children: [
              _buildItemInformacion(
                icono: Icons.email_outlined,
                titulo: 'Correo electrónico',
                valor: 'juan.perez@email.com',
              ),
              const Divider(height: 20),
              _buildItemInformacion(
                icono: Icons.calendar_today_outlined,
                titulo: 'Miembro desde',
                valor: 'Enero 2024',
              ),
              const Divider(height: 20),
              _buildItemInformacion(
                icono: Icons.school_outlined,
                titulo: 'Nivel actual',
                valor: 'Intermedio (Nivel 3)',
              ),
              const Divider(height: 20),
              _buildItemInformacion(
                icono: Icons.flag_outlined,
                titulo: 'Objetivo diario',
                valor: '45 minutos',
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Botón para editar información
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () {
                Logger.debug('Editar información personal');
                // TODO: Navegar a edición
              },
              icon: const Icon(Icons.edit_outlined, size: 16),
              label: const Text('Editar información'),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF137FEC),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemInformacion({
    required IconData icono,
    required String titulo,
    required String valor,
  }) {
    return Row(
      children: [
        Icon(
          icono,
          color: const Color(0xFF137FEC),
          size: 20,
        ),
        
        const SizedBox(width: 12),
        
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                valor,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF111418),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSeccionSuscripcion() {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Mi Suscripción',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF111418),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Gratuito',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF10B981),
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          Text(
            'Plan actual: EduPath Gratis',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Beneficios del plan actual
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildItemBeneficio(
                incluido: true,
                texto: 'Acceso a 3 áreas de aprendizaje',
              ),
              _buildItemBeneficio(
                incluido: true,
                texto: '5 intentos de evaluación diarios',
              ),
              _buildItemBeneficio(
                incluido: false,
                texto: 'Acceso completo a todas las áreas',
              ),
              _buildItemBeneficio(
                incluido: false,
                texto: 'Evaluaciones ilimitadas',
              ),
              _buildItemBeneficio(
                incluido: false,
                texto: 'Certificados profesionales',
              ),
            ],
          ),
          
          const SizedBox(height: 20),
          
          // Botón para actualizar suscripción
          SizedBox(
            width: double.infinity,
            child: BotonPrimario(
              texto: 'Actualizar a Premium',
              onPressed: () {
                Navigator.of(context).pushNamed(RouteConstants.pricing);
              },
              icono: Icons.workspace_premium_outlined,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemBeneficio({
    required bool incluido,
    required String texto,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(
            incluido ? Icons.check_circle : Icons.remove_circle_outline,
            color: incluido ? const Color(0xFF10B981) : Colors.grey.shade400,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              texto,
              style: TextStyle(
                fontSize: 14,
                color: incluido
                    ? const Color(0xFF111418)
                    : Colors.grey.shade400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeccionConfiguracion() {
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Configuración',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111418),
            ),
          ),
          
          const SizedBox(height: 16),
          
          Column(
            children: [
              _buildItemConfiguracion(
                icono: Icons.notifications_outlined,
                titulo: 'Notificaciones',
                subtitulo: 'Personaliza tus alertas',
                onTap: () {
                  Logger.debug('Notificaciones presionado');
                  // TODO: Navegar a configuración de notificaciones
                },
              ),
              const Divider(height: 20),
              _buildItemConfiguracion(
                icono: Icons.security_outlined,
                titulo: 'Privacidad y seguridad',
                subtitulo: 'Gestiona tus datos',
                onTap: () {
                  Logger.debug('Privacidad presionado');
                  // TODO: Navegar a privacidad
                },
              ),
              const Divider(height: 20),
              _buildItemConfiguracion(
                icono: Icons.help_outline,
                titulo: 'Ayuda y soporte',
                subtitulo: 'Centro de ayuda y contacto',
                onTap: () {
                  Logger.debug('Ayuda presionado');
                  // TODO: Navegar a ayuda
                },
              ),
              const Divider(height: 20),
              _buildItemConfiguracion(
                icono: Icons.info_outline,
                titulo: 'Acerca de',
                subtitulo: 'Versión 1.0.0',
                onTap: () {
                  Logger.debug('Acerca de presionado');
                  // TODO: Navegar a acerca de
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItemConfiguracion({
    required IconData icono,
    required String titulo,
    required String subtitulo,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xFF137FEC).withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icono,
          color: const Color(0xFF137FEC),
          size: 20,
        ),
      ),
      title: Text(
        titulo,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Color(0xFF111418),
        ),
      ),
      subtitle: Text(
        subtitulo,
        style: TextStyle(
          fontSize: 14,
          color: Colors.grey.shade600,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: Colors.grey,
      ),
      onTap: onTap,
    );
  }

  Widget _buildBotonCerrarSesion(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: BotonSecundario(
        texto: 'Cerrar Sesión',
        onPressed: () {
          _mostrarDialogoCerrarSesion(context);
        },
        icono: Icons.logout,
        colorTexto: const Color(0xFFDC2626),
        colorBorde: const Color(0xFFDC2626).withOpacity(0.5),
        colorFondo: const Color(0xFFFEF2F2),
      ),
    );
  }

  void _mostrarDialogoCerrarSesion(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar Sesión'),
        content: const Text(
          '¿Estás seguro de que deseas cerrar sesión? '
          'Tu progreso se guardará automáticamente.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _cerrarSesion(context);
            },
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFDC2626),
            ),
            child: const Text('Cerrar Sesión'),
          ),
        ],
      ),
    );
  }

  void _cerrarSesion(BuildContext context) {
    // Usar el AuthBloc para cerrar sesión
    final authBloc = context.read<AuthBloc>();
    authBloc.add(const CerrarSesionEvent());
    
    // Navegar al login
    Navigator.of(context).pushNamedAndRemoveUntil(
      RouteConstants.login,
      (route) => false,
    );
  }
}