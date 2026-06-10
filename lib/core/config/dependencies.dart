part of 'config.dart';

final sl = GetIt.instance;

Future<void> _setupDependencies() async {
  await _core;
  return Future.value();
}

Future<void> get _core async {
  sl.registerLazySingleton<Client>(() => Client());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(client: sl()));

  // Blocs
  sl.registerFactory(() => NavigationBloc());
}

