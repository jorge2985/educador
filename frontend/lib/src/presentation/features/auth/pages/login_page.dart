// Página de inicio de sesión de la aplicación
// Permite a los usuarios autenticarse con email/contraseña o proveedores externos

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/auth_form.dart';
import '../../../../core/utils/logger.dart';
import '../../../routes/route_constants.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Evitar que el teclado empuje el contenido
      resizeToAvoidBottomInset: false,
      body: BlocProvider(
        // Crear y proporcionar el AuthBloc
        create: (context) => AuthBloc(
          authRepository: context.read(), // Se obtendrá del service locator
        ),
        child: const _LoginPageContent(),
      ),
    );
  }
}

// Contenido principal de la página de login
class _LoginPageContent extends StatelessWidget {
  const _LoginPageContent();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, estado) {
        // Escuchar cambios de estado para navegación o mostrar diálogos
        _manejarCambiosDeEstado(context, estado);
      },
      builder: (context, estado) {
        return Container(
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
          child: SafeArea(
            child: Stack(
              children: [
                // Fondo con elementos decorativos
                _buildFondo(),
                
                // Contenido principal
                SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 40),
                      
                      // Logo y título
                      _buildEncabezado(),
                      
                      const SizedBox(height: 40),
                      
                      // Formulario de login
                      Card(
                        elevation: 8,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              // Título del formulario
                              const Text(
                                'Iniciar Sesión',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF111418),
                                ),
                              ),
                              
                              const SizedBox(height: 8),
                              
                              const Text(
                                'Ingresa tus credenciales para continuar',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF637588),
                                ),
                              ),
                              
                              const SizedBox(height: 24),
                              
                              // Formulario de autenticación
                              AuthForm(
                                estaCargando: estado.estaCargando,
                                // Callback para iniciar sesión
                                onIniciarSesion: (correo, contrasena, recordar) {
                                  context.read<AuthBloc>().add(
                                    IniciarSesionEvent(
                                      correo: correo,
                                      contrasena: contrasena,
                                      recordarSesion: recordar,
                                    ),
                                  );
                                },
                                // Callback para registrar
                                onRegistrar: () {
                                  Navigator.of(context).pushNamed(
                                    RouteConstants.register,
                                  );
                                },
                                // Callback para recuperar contraseña
                                onRecuperarContrasena: () {
                                  Navigator.of(context).pushNamed(
                                    RouteConstants.forgotPassword,
                                  );
                                },
                              ),
                              
                              const SizedBox(height: 24),
                              
                              // Divisor "O continúa con"
                              _buildDivisor(),
                              
                              const SizedBox(height: 16),
                              
                              // Botones de login social
                              _buildBotonesSociales(),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 30),
                      
                      // Enlace a términos y condiciones
                      _buildTerminosYCondiciones(),
                      
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
                
                // Overlay de carga
                if (estado.estaCargando) _buildOverlayCarga(),
              ],
            ),
          ),
        );
      },
    );
  }

  // Widget para el fondo decorativo
  Widget _buildFondo() {
    return Positioned.fill(
      child: Column(
        children: [
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/auth_bg_pattern.png'),
                  fit: BoxFit.cover,
                  opacity: 0.1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget para el encabezado con logo y título
  Widget _buildEncabezado() {
    return Column(
      children: [
        // Logo de la aplicación
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(
            Icons.school_rounded,
            size: 48,
            color: Color(0xFF137FEC),
          ),
        ),
        
        const SizedBox(height: 20),
        
        // Título de la aplicación
        const Text(
          'EduPath',
          style: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        
        const SizedBox(height: 8),
        
        // Subtítulo
        const Text(
          'Tu camino hacia el conocimiento',
          style: TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  // Widget para el divisor "O continúa con"
  Widget _buildDivisor() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 1,
            color: const Color(0xFFE5E7EB),
          ),
        ),
        
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'O continúa con',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
            ),
          ),
        ),
        
        Expanded(
          child: Container(
            height: 1,
            color: const Color(0xFFE5E7EB),
          ),
        ),
      ],
    );
  }

  // Widget para botones de login social
  Widget _buildBotonesSociales() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Botón de Google
        _buildBotonSocial(
          icono: Icons.g_translate,
          color: const Color(0xFFDB4437),
          texto: 'Google',
          onTap: () {
            // TODO: Implementar login con Google
            Logger.debug('Login con Google presionado');
          },
        ),
        
        const SizedBox(width: 16),
        
        // Botón de Apple
        _buildBotonSocial(
          icono: Icons.apple,
          color: Colors.black,
          texto: 'Apple',
          onTap: () {
            // TODO: Implementar login con Apple
            Logger.debug('Login con Apple presionado');
          },
        ),
      ],
    );
  }

  // Widget para un botón social individual
  Widget _buildBotonSocial({
    required IconData icono,
    required Color color,
    required String texto,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFE5E7EB)),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icono,
                color: color,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                texto,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget para términos y condiciones
  Widget _buildTerminosYCondiciones() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: const TextStyle(
            fontSize: 12,
            color: Colors.white70,
          ),
          children: [
            const TextSpan(text: 'Al continuar, aceptas los '),
            TextSpan(
              text: 'Términos de Servicio',
              style: const TextStyle(
                color: Colors.white,
                decoration: TextDecoration.underline,
              ),
              // TODO: Implementar navegación a términos
            ),
            const TextSpan(text: ' y '),
            TextSpan(
              text: 'Política de Privacidad',
              style: const TextStyle(
                color: Colors.white,
                decoration: TextDecoration.underline,
              ),
              // TODO: Implementar navegación a privacidad
            ),
            const TextSpan(text: ' de EduPath.'),
          ],
        ),
      ),
    );
  }

  // Widget para overlay de carga
  Widget _buildOverlayCarga() {
    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.5),
        child: const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF137FEC)),
          ),
        ),
      ),
    );
  }

  // Método para manejar cambios de estado del AuthBloc
  void _manejarCambiosDeEstado(BuildContext context, AuthState estado) {
    if (estado is AuthEstadoAutenticado) {
      // Usuario autenticado exitosamente - navegar al dashboard
      Logger.debug('Usuario autenticado, navegando al dashboard');
      Navigator.of(context).pushReplacementNamed(RouteConstants.dashboard);
      
    } else if (estado is AuthEstadoError && estado.mensajeError != null) {
      // Mostrar error al usuario
      _mostrarError(context, estado.mensajeError!);
      
    } else if (estado is AuthEstadoSesionExpirada) {
      // Sesión expirada - mostrar mensaje y redirigir
      _mostrarSesionExpirada(context);
    }
  }

  // Método para mostrar errores
  void _mostrarError(BuildContext context, String mensaje) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(mensaje),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      );
    });
  }

  // Método para manejar sesión expirada
  void _mostrarSesionExpirada(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('Sesión Expirada'),
          content: const Text('Tu sesión ha expirado. Por favor inicia sesión nuevamente.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Navegar al login
                Navigator.of(context).pushReplacementNamed(RouteConstants.login);
              },
              child: const Text('Aceptar'),
            ),
          ],
        ),
      );
    });
  }
}