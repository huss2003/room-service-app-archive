// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'di.dart';

// **************************************************************************
// KiwiInjectorGenerator
// **************************************************************************

class _$Injector extends Injector {
  @override
  void configure() {
    final KiwiContainer container = KiwiContainer();
    container
      ..registerSingleton((c) => AppRouter())
      ..registerSingleton((c) => ApiClient())
      ..registerSingleton((c) => CommonClient())
      ..registerSingleton((c) => LocalDataSource())
      ..registerSingleton(
          (c) => AuthenticationRemoteDataSource(c<CommonClient>()))
      ..registerSingleton((c) => StaffRemoteDataSource(c<ApiClient>()))
      ..registerSingleton((c) => TicketsRemoteDataSource(c<ApiClient>()))
      ..registerSingleton((c) => AuthenticationRepository(
          c<AuthenticationRemoteDataSource>(), c<LocalDataSource>()))
      ..registerSingleton((c) => StaffRepository(c<StaffRemoteDataSource>()))
      ..registerSingleton(
          (c) => TicketsRepository(c<TicketsRemoteDataSource>()))
      ..registerFactory(
          (c) => SplashScreenProvider(c<LocalDataSource>(), c<AppRouter>()))
      ..registerFactory((c) =>
          LoginScreenProvider(c<AuthenticationRepository>(), c<AppRouter>()))
      ..registerFactory((c) => HomeScreenProvider(c<AuthenticationRepository>(),
          c<StaffRepository>(), c<TicketsRepository>(), c<AppRouter>()));
  }
}
