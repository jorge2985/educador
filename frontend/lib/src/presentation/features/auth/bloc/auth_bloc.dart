// Archivo principal del Bloc de Autenticación
// Maneja toda la lógica de autenticación, registro, cierre de sesión, etc.

import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_event.dart';
import 'auth_state.dart';
import '../../../domain/repositories/auth_repository.dart';
import '../../../../core/utils/logger.dart';

// Bloc que maneja todos los eventos relacionados con autenticación
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;
  StreamSubscription? _authSubscription;

  AuthBloc({required AuthRepository authRepository})
      : _authRepository = authRepository,
        super(const AuthEstadoInicial()) {
    // Mapeo de eventos a handlers
    on<VerificarSesionEvent>(_onVerificarSesion);
    on<IniciarSesionEvent>(_onIniciarSesion);
    on<RegistrarUsuarioEvent>(_onRegistrarUsuario);
    on<CerrarSesionEvent>(_onCerrarSesion);
    on<RecuperarContrasenaEvent>(_onRecuperarContrasena);
    on<ActualizarPerfilEvent>(_onActualizarPerfil);
    on<CambiarContrasenaEvent>(_onCambiarContrasena);
    on<RefrescarTokenEvent>(_onRefrescarToken);

    // Verificar sesión al iniciar el Bloc
    add(const VerificarSesionEvent());
  }

  // Handler para verificar sesión existente
  Future<void> _onVerificarSesion(
    VerificarSesionEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(const AuthEstadoCargando());
      
      // TODO: Implementar verificación real con el repositorio
      Logger.debug('Verificando sesión existente...');
      
      // Simulación de verificación
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Por ahora, siempre retorna no autenticado
      // En producción, aquí se verificaría el token almacenado
      emit(const AuthEstadoNoAutenticado());
      
    } catch (error, stackTrace) {
      Logger.error('Error al verificar sesión', error, stackTrace);
      emit(AuthEstadoError(
        codigoError: 'VERIFICACION_FALLIDA',
        mensajeError: 'Error al verificar la sesión',
      ));
    }
  }

  // Handler para iniciar sesión con email/contraseña
  Future<void> _onIniciarSesion(
    IniciarSesionEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(const AuthEstadoCargando());
      
      // Validar campos
      if (event.correo.isEmpty || event.contrasena.isEmpty) {
        emit(AuthEstadoError(
          codigoError: 'CAMPOS_VACIOS',
          mensajeError: 'Todos los campos son requeridos',
        ));
        return;
      }
      
      Logger.debug('Intentando iniciar sesión para: ${event.correo}');
      
      // TODO: Implementar autenticación real con el repositorio
      // Por ahora, simulamos una autenticación exitosa
      await Future.delayed(const Duration(seconds: 1));
      
      // Simulación de credenciales válidas
      final credencialesValidas = 
          event.correo.contains('@') && event.contrasena.length >= 6;
      
      if (!credencialesValidas) {
        emit(AuthEstadoError.credencialesInvalidas());
        return;
      }
      
      // Éxito - usuario autenticado
      emit(AuthEstadoAutenticado(
        nombreUsuario: event.correo.split('@').first,
        correoUsuario: event.correo,
        rolUsuario: 'free_user', // Por defecto free_user
        tokenAcceso: 'simulated_token_${DateTime.now().millisecondsSinceEpoch}',
      ));
      
    } catch (error, stackTrace) {
      Logger.error('Error al iniciar sesión', error, stackTrace);
      emit(AuthEstadoError.servidor());
    }
  }

  // Handler para registrar nuevo usuario
  Future<void> _onRegistrarUsuario(
    RegistrarUsuarioEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(const AuthEstadoCargando());
      
      // Validaciones básicas
      if (event.nombreCompleto.isEmpty ||
          event.correo.isEmpty ||
          event.contrasena.isEmpty ||
          event.confirmarContrasena.isEmpty) {
        emit(AuthEstadoError(
          codigoError: 'CAMPOS_VACIOS',
          mensajeError: 'Todos los campos son requeridos',
        ));
        return;
      }
      
      if (event.contrasena != event.confirmarContrasena) {
        emit(AuthEstadoError(
          codigoError: 'CONTRASENAS_NO_COINCIDEN',
          mensajeError: 'Las contraseñas no coinciden',
        ));
        return;
      }
      
      if (event.contrasena.length < 6) {
        emit(AuthEstadoError(
          codigoError: 'CONTRASENA_DEBIL',
          mensajeError: 'La contraseña debe tener al menos 6 caracteres',
        ));
        return;
      }
      
      Logger.debug('Registrando nuevo usuario: ${event.correo}');
      
      // TODO: Implementar registro real con el repositorio
      await Future.delayed(const Duration(seconds: 1));
      
      // Simulación de registro exitoso
      emit(AuthEstadoRegistroExitoso(correo: event.correo));
      
      // Luego de registro exitoso, autenticar automáticamente
      await Future.delayed(const Duration(milliseconds: 500));
      emit(AuthEstadoAutenticado(
        nombreUsuario: event.nombreCompleto,
        correoUsuario: event.correo,
        rolUsuario: 'free_user',
        tokenAcceso: 'simulated_token_${DateTime.now().millisecondsSinceEpoch}',
      ));
      
    } catch (error, stackTrace) {
      Logger.error('Error al registrar usuario', error, stackTrace);
      
      if (error.toString().contains('already exists')) {
        emit(AuthEstadoError.correoEnUso());
      } else {
        emit(AuthEstadoError.servidor());
      }
    }
  }

  // Handler para cerrar sesión
  Future<void> _onCerrarSesion(
    CerrarSesionEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(const AuthEstadoCargando());
      
      Logger.debug('Cerrando sesión...');
      
      // TODO: Implementar cierre de sesión real
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Éxito - usuario no autenticado
      emit(const AuthEstadoNoAutenticado());
      
    } catch (error, stackTrace) {
      Logger.error('Error al cerrar sesión', error, stackTrace);
      emit(AuthEstadoError(
        codigoError: 'CIERRE_FALLIDO',
        mensajeError: 'Error al cerrar sesión',
      ));
    }
  }

  // Handler para recuperar contraseña
  Future<void> _onRecuperarContrasena(
    RecuperarContrasenaEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(const AuthEstadoCargando());
      
      if (event.correo.isEmpty || !event.correo.contains('@')) {
        emit(AuthEstadoError(
          codigoError: 'CORREO_INVALIDO',
          mensajeError: 'Correo electrónico inválido',
        ));
        return;
      }
      
      Logger.debug('Enviando correo de recuperación a: ${event.correo}');
      
      // TODO: Implementar recuperación real
      await Future.delayed(const Duration(seconds: 1));
      
      // Simulación de envío exitoso
      emit(AuthEstadoRecuperacionIniciada(correo: event.correo));
      
    } catch (error, stackTrace) {
      Logger.error('Error al recuperar contraseña', error, stackTrace);
      emit(AuthEstadoError.servidor());
    }
  }

  // Handler para actualizar perfil
  Future<void> _onActualizarPerfil(
    ActualizarPerfilEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(const AuthEstadoCargando());
      
      if (event.nombreCompleto.isEmpty) {
        emit(AuthEstadoError(
          codigoError: 'NOMBRE_VACIO',
          mensajeError: 'El nombre no puede estar vacío',
        ));
        return;
      }
      
      Logger.debug('Actualizando perfil...');
      
      // TODO: Implementar actualización real
      await Future.delayed(const Duration(seconds: 1));
      
      // Simulación de éxito
      if (state is AuthEstadoAutenticado) {
        final estadoActual = state as AuthEstadoAutenticado;
        emit(AuthEstadoAutenticado(
          nombreUsuario: event.nombreCompleto,
          correoUsuario: estadoActual.correoUsuario,
          rolUsuario: estadoActual.rolUsuario,
          tokenAcceso: estadoActual.tokenAcceso,
        ));
      }
      
    } catch (error, stackTrace) {
      Logger.error('Error al actualizar perfil', error, stackTrace);
      emit(AuthEstadoError.servidor());
    }
  }

  // Handler para cambiar contraseña
  Future<void> _onCambiarContrasena(
    CambiarContrasenaEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      emit(const AuthEstadoCargando());
      
      // Validaciones
      if (event.nuevaContrasena != event.confirmarContrasena) {
        emit(AuthEstadoError(
          codigoError: 'CONTRASENAS_NO_COINCIDEN',
          mensajeError: 'Las nuevas contraseñas no coinciden',
        ));
        return;
      }
      
      if (event.nuevaContrasena.length < 6) {
        emit(AuthEstadoError(
          codigoError: 'CONTRASENA_DEBIL',
          mensajeError: 'La nueva contraseña debe tener al menos 6 caracteres',
        ));
        return;
      }
      
      Logger.debug('Cambiando contraseña...');
      
      // TODO: Implementar cambio real
      await Future.delayed(const Duration(seconds: 1));
      
      // Simulación de éxito
      emit(const AuthEstadoNoAutenticado(
        mensaje: 'Contraseña cambiada exitosamente. Por favor inicia sesión nuevamente.',
      ));
      
    } catch (error, stackTrace) {
      Logger.error('Error al cambiar contraseña', error, stackTrace);
      emit(AuthEstadoError.servidor());
    }
  }

  // Handler para refrescar token
  Future<void> _onRefrescarToken(
    RefrescarTokenEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      Logger.debug('Refrescando token de autenticación...');
      
      // TODO: Implementar refresh real
      await Future.delayed(const Duration(milliseconds: 300));
      
      // Simulación de éxito
      if (state is AuthEstadoAutenticado) {
        final estadoActual = state as AuthEstadoAutenticado;
        emit(AuthEstadoAutenticado(
          nombreUsuario: estadoActual.nombreUsuario,
          correoUsuario: estadoActual.correoUsuario,
          rolUsuario: estadoActual.rolUsuario,
          tokenAcceso: 'refreshed_token_${DateTime.now().millisecondsSinceEpoch}',
        ));
      }
      
    } catch (error, stackTrace) {
      Logger.error('Error al refrescar token', error, stackTrace);
      emit(const AuthEstadoSesionExpirada());
    }
  }

  // Método para cerrar recursos
  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}