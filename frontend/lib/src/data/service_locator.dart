import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'datasources/local/local_datasource.dart';
import 'datasources/remote/api_client.dart';
import 'repositories/auth_repository_impl.dart';
import 'repositories/learning_repository_impl.dart';
import 'repositories/payment_repository_impl.dart';
import '../../src/domain/repositories/auth_repository.dart';
import '../../src/domain/repositories/learning_repository.dart';
import '../../src/domain/repositories/payment_repository.dart';
import '../../src/core/utils/connectivity_service.dart';

final GetIt serviceLocator = GetIt.instance;

Future<void> init() async {
  await _initCore();
  await _initServices();
  await _initRepositories();
  await _initDataSources();
  await _initUseCases(); // Se agregará después
}

Future<void> _initCore() async {
  // Shared Preferences
  final sharedPreferences = await SharedPreferences.getInstance();
  serviceLocator.registerLazySingleton<SharedPreferences>(
    () => sharedPreferences,
  );
  
  // Connectivity Service
  serviceLocator.registerLazySingleton<ConnectivityService>(
    () => ConnectivityService(),
  );
}

Future<void> _initServices() async {
  // API Client
  serviceLocator.registerLazySingleton<ApiClient>(
    () => ApiClient(),
  );
  
  // Local DataSource
  serviceLocator.registerLazySingleton<LocalDataSource>(
    () => LocalDataSourceImpl(
      sharedPreferences: serviceLocator(),
    ),
  );
}

Future<void> _initDataSources() async {
  // Los DataSources serán registrados por los repositorios
}

Future<void> _initRepositories() async {
  // Auth Repository
  serviceLocator.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      apiClient: serviceLocator(),
      localDataSource: serviceLocator(),
    ),
  );
  
  // Learning Repository
  serviceLocator.registerLazySingleton<LearningRepository>(
    () => LearningRepositoryImpl(
      apiClient: serviceLocator(),
      localDataSource: serviceLocator(),
    ),
  );
  
  // Payment Repository
  serviceLocator.registerLazySingleton<PaymentRepository>(
    () => PaymentRepositoryImpl(
      apiClient: serviceLocator(),
      localDataSource: serviceLocator(),
    ),
  );
}

Future<void> _initUseCases() async {
  // Se agregarán cuando se creen los use cases
  // Ejemplo:
  // serviceLocator.registerLazySingleton(() => LoginUser(serviceLocator()));
  // serviceLocator.registerLazySingleton(() => GetLearningAreas(serviceLocator()));
}