import 'package:kiwi/kiwi.dart';
import 'package:room_service_app/core/navigation/app_router.dart';
import 'package:room_service_app/core/networking/api_client.dart';
import 'package:room_service_app/data/dataSources/local_data_source.dart';
import 'package:room_service_app/data/dataSources/remoteDataSources/authentication_remote_data_source.dart';
import 'package:room_service_app/data/dataSources/remoteDataSources/staff_remote_data_source.dart';
import 'package:room_service_app/data/dataSources/remoteDataSources/tickets_remote_data_source.dart';
import 'package:room_service_app/domain/repositories/authentication_repository.dart';
import 'package:room_service_app/domain/repositories/staff_repository.dart';
import 'package:room_service_app/domain/repositories/tickets_repository.dart';
import 'package:room_service_app/presentation/screens/homeScreen/home_screen_provider.dart';
import 'package:room_service_app/presentation/screens/loginScreen/login_screen_provider.dart';
import 'package:room_service_app/presentation/screens/splashScreen/splash_screen_provider.dart';

part 'di.g.dart';

abstract class Injector {
  static void setUp() {
    _$Injector().configure();
  }

  static T Function<T>([String? name]) get resolve => KiwiContainer().resolve;

  /// Navigation
  @Register.singleton(AppRouter)

  /// Data
  @Register.singleton(ApiClient)
  @Register.singleton(CommonClient)
  @Register.singleton(LocalDataSource)
  @Register.singleton(AuthenticationRemoteDataSource)
  @Register.singleton(StaffRemoteDataSource)
  @Register.singleton(TicketsRemoteDataSource)

  /// Repositories
  @Register.singleton(AuthenticationRepository)
  @Register.singleton(StaffRepository)
  @Register.singleton(TicketsRepository)

  /// Providers
  @Register.factory(SplashScreenProvider)
  @Register.factory(LoginScreenProvider)
  @Register.factory(HomeScreenProvider)

  /// Configure
  void configure();
}
