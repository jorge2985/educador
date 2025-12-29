// Archivo para configuración de inyección de dependencias del módulo de autenticación
// Separa la configuración de dependencias específicas del auth module

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'bloc/auth_bloc.dart';

/// Configura las dependencias específicas del módulo de autenticación
void configurarInyeccionAuth() {
  final serviceLocator = GetIt.instance;
  
  // Registrar el AuthBloc como factory (se crea nueva instancia cada vez)
  // Esto es importante porque cada pantalla necesita su propia instancia
  serviceLocator.registerFactory<AuthBloc>(
    () => AuthBloc(
      authRepository: serviceLocator(),
    ),
  );
}

/// Proveedor de AuthBloc para uso en widgets
/// Envuelve un widget con el AuthBloc ya configurado
class AuthBlocProvider extends StatelessWidget {
  final Widget child;
  
  const AuthBlocProvider({
    super.key,
    required this.child,
  });
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(
        authRepository: GetIt.instance(),
      ),
      child: child,
    );
  }
}

/// Mixin para acceder fácilmente al AuthBloc desde cualquier widget
mixin AuthBlocMixin<T extends StatefulWidget> on State<T> {
  AuthBloc get authBloc => context.read<AuthBloc>();
}

/// Mixin para escuchar cambios en el AuthBloc
mixin AuthBlocListenerMixin<T extends StatefulWidget> on State<T> {
  @override
  void initState() {
    super.initState();
    
    // Escuchar cambios en el estado de autenticación
    final authBloc = context.read<AuthBloc>();
    
    // Se puede agregar lógica específica aquí
    // Por ejemplo, redirigir automáticamente cuando el usuario se autentica
  }
}

/// Widget helper para mostrar loading durante operaciones de auth
class AuthLoadingOverlay extends StatelessWidget {
  final bool estaCargando;
  final Widget child;
  
  const AuthLoadingOverlay({
    super.key,
    required this.estaCargando,
    required this.child,
  });
  
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (estaCargando)
          Container(
            color: Colors.black.withOpacity(0.5),
            child: const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF137FEC)),
              ),
            ),
          ),
      ],
    );
  }
}

/// Dialog para errores de autenticación
void mostrarDialogoErrorAuth(BuildContext context, String mensaje) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      title: const Text('Error de Autenticación'),
      content: Text(mensaje),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Aceptar'),
        ),
      ],
    ),
  );
}

/// Snackbar para mensajes de éxito de autenticación
void mostrarSnackbarExitoAuth(BuildContext context, String mensaje) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(mensaje),
      backgroundColor: Colors.green,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      duration: const Duration(seconds: 3),
    ),
  );
}

/// Helper para formatear errores de autenticación
String formatearMensajeError(String codigoError) {
  final mensajes = {
    'CREDENCIALES_INVALIDAS': 'Correo o contraseña incorrectos',
    'CORREO_EN_USO': 'El correo electrónico ya está registrado',
    'SIN_CONEXION': 'No hay conexión a internet',
    'ERROR_SERVIDOR': 'Error en el servidor',
    'USUARIO_NO_ENCONTRADO': 'Usuario no encontrado',
    'CONTRASENA_INCORRECTA': 'Contraseña incorrecta',
    'TOKEN_EXPIRADO': 'La sesión ha expirado',
    'CORREO_NO_VERIFICADO': 'Por favor verifica tu correo electrónico',
  };
  
  return mensajes[codigoError] ?? 'Ocurrió un error inesperado';
}