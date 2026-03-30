import 'package:flutter/material.dart';
import 'package:room_service_app/core/appVersionChecker/app_version_checker.dart';
import 'package:room_service_app/core/navigation/app_router.dart';
import 'package:room_service_app/core/navigation/base_app_router.dart';
import 'package:room_service_app/core/utils/extensions.dart';
import 'package:room_service_app/core/utils/remote_config.dart';
import 'package:room_service_app/data/dataSources/local_data_source.dart';
import 'package:room_service_app/data/models/user_model.dart';
import 'package:provider/provider.dart';

class SplashScreenProvider extends ChangeNotifier {
  final LocalDataSource _localDataSource;
  final AppRouter _appRouter;

  SplashScreenProvider(this._localDataSource, this._appRouter);

  factory SplashScreenProvider.of(context) =>
      Provider.of<SplashScreenProvider>(context, listen: false);

  void init(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2), () {});

    await AppRemoteConfig.fetchRemoteConfig();

    if(!context.mounted) {
      return;
    }

    bool isVerified = await AppVersionChecker.checkAppVersion(
      context,
      showDialog: true,
    );

    if(!isVerified) {
      return;
    }

    UserModel? user = _localDataSource.getUserModel();
    bool? isAuthenticated = user?.id.isValidId();

    if (!(isAuthenticated ?? false)) {
      _appRouter.navigateToLoginScreen(
        options: NavigationOptions(replace: true),
      );
      return;
    }

    _appRouter.navigateToHomeScreen(
      options: NavigationOptions(replace: true),
    );
  }
}
