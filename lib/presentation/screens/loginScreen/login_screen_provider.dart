import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:room_service_app/core/navigation/app_router.dart';
import 'package:room_service_app/core/navigation/base_app_router.dart';
import 'package:room_service_app/core/networking/http_client.dart';
import 'package:room_service_app/core/notifications/fcm_helper.dart';
import 'package:room_service_app/core/utils/extensions.dart';
import 'package:room_service_app/data/models/user_model.dart';
import 'package:room_service_app/domain/repositories/authentication_repository.dart';

class LoginScreenProvider extends ChangeNotifier {
  final AuthenticationRepository _authRepo;
  final AppRouter appRouter;
  late final TextEditingController usernameController;
  late final TextEditingController passwordController;

  factory LoginScreenProvider.of(context) =>
      Provider.of<LoginScreenProvider>(context, listen: false);

  LoginScreenProvider(this._authRepo, this.appRouter) {
    usernameController = TextEditingController();
    passwordController = TextEditingController();
  }

  void login() async {
    try {
      if (!_validate()) {
        appRouter.showSimpleAlertDialog(title: "Error", message: "Invalid Credentials");
        return;
      }

      appRouter.showLoadingDialog(title: "Logging in...");

      String username = usernameController.text;
      String password = passwordController.text;
      String fcmToken = await FCMHelper.instance().getFCMToken() ?? "";

      UserModel u = await _authRepo.login(username, password, fcmToken);

      appRouter.dismissLoadingDialog();
      appRouter.navigateToHomeScreen(
        options: NavigationOptions(replace: true),
      );
    } catch (e) {
      String errorMessage = e.toString();
      if (e is SHttpException) {
        errorMessage = e.message ?? "Unknown error";
      }
      appRouter.dismissLoadingDialog();
      appRouter.showSimpleAlertDialog(title: "Error", message: "Unable to login, please check your credentials");
    }
  }

  bool _validate() {
    if (!usernameController.text.isValid()) {
      return false;
    }

    if (!passwordController.text.isValid()) {
      return false;
    }

    return true;
  }
}
