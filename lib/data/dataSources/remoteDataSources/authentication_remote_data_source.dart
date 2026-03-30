import 'package:room_service_app/core/networking/api_client.dart';
import 'package:room_service_app/core/networking/http_client.dart';
import 'package:room_service_app/data/models/user_model.dart';

class AuthenticationRemoteDataSource {
  final CommonClient httpClient;

  AuthenticationRemoteDataSource(this.httpClient);

  Future<UserModel> login(
    String username,
    String password,
    String fcmToken,
  ) async {
    UserModel user = await httpClient.post<UserModel>(
      "Users/ValidateUser",
      body: {
        'UserName': username,
        'Password': password,
        'fcmtoken': fcmToken,
      },
      parser: (dynamic res) {
        if (res != null && res["user"] != null) {
          UserModel u = UserModel.fromJson(res["user"]);
          return u;
        }
        throw SHttpException(402, "Unauthorised");
      },
    );

    return user;
  }
}
