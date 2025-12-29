part of 'theme_cubit.dart';

/// Estado del tema de la aplicación
class ThemeState extends Equatable {
  /// Modo del tema actual (light, dark, system)
  final ThemeMode themeMode;

  const ThemeState({
    required this.themeMode,
  });

  /// Estado inicial con tema del sistema
  const ThemeState.initial() : themeMode = ThemeMode.system;

  /// Estado con tema claro
  const ThemeState.light() : themeMode = ThemeMode.light;

  /// Estado con tema oscuro
  const ThemeState.dark() : themeMode = ThemeMode.dark;

  /// Estado con tema del sistema
  const ThemeState.system() : themeMode = ThemeMode.system;

  /// Crea una copia del estado con valores modificados
  ThemeState copyWith({
    ThemeMode? themeMode,
  }) {
    return ThemeState(
      themeMode: themeMode ?? this.themeMode,
    );
  }

  @override
  List<Object> get props => [themeMode];

  @override
  String toString() => 'ThemeState(themeMode: $themeMode)';
}

