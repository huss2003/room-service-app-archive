import 'dart:io';

import 'package:room_service_app/core/di/di.dart';
import 'package:room_service_app/core/networking/api_client.dart';
import 'package:room_service_app/data/dataSources/local_data_source.dart';
import 'package:room_service_app/data/dataSources/remoteDataSources/authentication_remote_data_source.dart';
import 'package:room_service_app/data/models/user_model.dart';

class AuthenticationRepository {
  final AuthenticationRemoteDataSource _authRemoteDataSource;
  final LocalDataSource _localDataSource;

  AuthenticationRepository(this._authRemoteDataSource, this._localDataSource);

  UserModel? getUserModel() => _localDataSource.getUserModel();

  Future<UserModel> login(
    String username,
    String password,
    String fcmToken,
  ) async {
    UserModel user = await _authRemoteDataSource.login(
      username,
      password,
      fcmToken,
    );
    await _localDataSource.setUserModel(user);
    Injector.resolve<ApiClient>().updateToken();
    return user;
  }

  Future<bool> logout() async {
    return await _localDataSource.clearUserData();
  }
}
