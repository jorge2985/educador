// Página de bienvenida inicial (onboarding)
// Introduce la aplicación y guía al usuario a crear cuenta o iniciar sesión

import 'package:flutter/material.dart';

import '../../../../core/widgets/custom_button.dart';
import '../../../routes/route_constants.dart';
import '../../../../core/utils/logger.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Fondo decorativo
            _buildFondo(),
            
            // Contenido principal
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(),
                  
                  // Logo y título
                  _buildEncabezado(),
                  
                  const SizedBox(height: 40),
                  
                  // Características principales
                  _buildCaracteristicas(),
                  
                  const Spacer(),
                  
                  // Botones de acción
                  _buildBotonesAccion(context),
                  
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFondo() {
    return Positioned.fill(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF137FEC),
              Color(0xFF0EA5E9),
            ],
          ),
        ),
        child: Opacity(
          opacity: 0.1,
          child: Image.asset(
            'assets/images/welcome_pattern.png',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget _buildEncabezado() {
    return Column(
      children: [
        // Logo de la aplicación
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Icon(
            Icons.school_rounded,
            size: 60,
            color: Color(0xFF137FEC),
          ),
        ),
        
        const SizedBox(height: 24),
        
        // Título principal
        const Text(
          'Bienvenido a EduPath',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
        
        const SizedBox(height: 12),
        
        // Subtítulo
        const Text(
          'Tu camino personalizado hacia el conocimiento. '
          'Domina nuevas habilidades con rutas estructuradas.',
          style: TextStyle(
            fontSize: 16,
            color: Colors.white70,
            height: 1.6,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildCaracteristicas() {
    return Column(
      children: [
        _buildItemCaracteristica(
          icono: Icons.school_outlined,
          titulo: 'Rutas Estructuradas',
          descripcion: '10 niveles progresivos por área',
        ),
        
        const SizedBox(height: 20),
        
        _buildItemCaracteristica(
          icono: Icons.auto_awesome_motion_outlined,
          titulo: 'Contenido Adaptativo',
          descripcion: 'Aprende a tu propio ritmo',
        ),
        
        const SizedBox(height: 20),
        
        _buildItemCaracteristica(
          icono: Icons.workspace_premium_outlined,
          titulo: 'Certificaciones',
          descripcion: 'Obtén certificados profesionales',
        ),
      ],
    );
  }

  Widget _buildItemCaracteristica({
    required IconData icono,
    required String titulo,
    required String descripcion,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icono,
              color: Colors.white,
              size: 24,
            ),
          ),
          
          const SizedBox(width: 16),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                
                const SizedBox(height: 4),
                
                Text(
                  descripcion,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBotonesAccion(BuildContext context) {
    return Column(
      children: [
        // Botón para crear cuenta
        BotonPrimario(
          texto: 'Crear Cuenta Gratis',
          onPressed: () {
            Navigator.of(context).pushNamed(RouteConstants.register);
          },
          colorFondo: Colors.white,
          colorTexto: const Color(0xFF137FEC),
          borderRadius: 16,
          padding: const EdgeInsets.symmetric(vertical: 18),
        ),
        
        const SizedBox(height: 16),
        
        // Botón para iniciar sesión
        BotonSecundario(
          texto: 'Ya tengo una cuenta',
          onPressed: () {
            Navigator.of(context).pushNamed(RouteConstants.login);
          },
          colorTexto: Colors.white,
          colorBorde: Colors.white.withOpacity(0.3),
          borderRadius: 16,
          padding: const EdgeInsets.symmetric(vertical: 18),
        ),
        
        const SizedBox(height: 24),
        
        // Enlace para continuar como invitado
        TextButton(
          onPressed: () {
            Logger.debug('Continuar como invitado');
            Navigator.of(context).pushReplacementNamed(RouteConstants.dashboard);
          },
          style: TextButton.styleFrom(
            foregroundColor: Colors.white70,
          ),
          child: const Text('Continuar como invitado'),
        ),
        
        const SizedBox(height: 16),
        
        // Términos y condiciones
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Al continuar, aceptas nuestros Términos de Servicio y Política de Privacidad.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
        ),
      ],
    );
  }
}