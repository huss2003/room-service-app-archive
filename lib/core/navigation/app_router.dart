import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:room_service_app/core/navigation/base_app_router.dart';
import 'package:room_service_app/presentation/screens/homeScreen/home_screen.dart';
import 'package:room_service_app/presentation/screens/loginScreen/login_screen.dart';
import 'package:room_service_app/presentation/screens/splashScreen/splash_screen.dart';
import 'package:room_service_app/core/navigation/base_app_router.dart';
import 'package:room_service_app/core/utils/global.dart';

class AppRouter extends BaseAppRouter {
  AppRouter() : super(navigatorKeyGlobal);

  factory AppRouter.of(context) =>
      Provider.of<AppRouter>(context, listen: false);

  void navigateToRoot() {
    navigatorKey.currentState
        ?.popUntil((Route<dynamic> route) => route.isFirst);
    navigateToSplashScreen(options: NavigationOptions(replace: true));
  }

  void popToHomeScreen() {
    navigatorKey.currentState?.popUntil(
      (Route<dynamic> route) => route.isFirst,
    );
  }

  Future<dynamic> navigateToSplashScreen({NavigationOptions? options}) async {
    return await navigateTo(const SplashScreen(), navigationOptions: options);
  }

  Future<dynamic> navigateToLoginScreen({NavigationOptions? options}) async {
    return await navigateTo(const LoginScreen(), navigationOptions: options);
  }

  Future<dynamic> navigateToHomeScreen({NavigationOptions? options}) async {
    return await navigateTo(const HomeScreen(), navigationOptions: options);
  }
}
