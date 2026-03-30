import 'package:flutter/material.dart';
import 'package:room_service_app/presentation/widgets/dialog_helper.dart';

class NavigationOptions {
  final bool replace;

  NavigationOptions({
    this.replace = false,
  });
}

abstract class BaseAppRouter {
  static const String loadingTag = "loadingTag";
  static const String alertTag = "alertTag";
  static const String bottomSheetTag = "bottomSheetTag";

  late final GlobalKey<NavigatorState> navigatorKey;

  BaseAppRouter(this.navigatorKey);

  Future<dynamic> showSimpleAlertDialog({
    String? title,
    String? message,
    String? description,
    ActionButton? positiveAction,
    ActionButton? negativeAction,
    bool isDismissible = true,
  }) async {
    return _showDialog(
      alertTag,
      widget: DialogHelper.createSimpleAlertDialog(
        title: title,
        message: message,
        description: description,
        positiveAction: positiveAction,
        negativeAction: negativeAction,
      ),
      isDismissible: isDismissible,
    );
  }

  // Future<dynamic> push({
  //   Widget screen,
  //   NavigationOptions navigationOptions,
  // }) async {
  //   await _navigateTo(screen, navigationOptions: navigationOptions);
  // }
  //
  // Future<dynamic> pushReplacement(
  //   Widget screen, {
  //   NavigationOptions navigationOptions,
  // }) async {
  //   await _navigateTo(screen, navigationOptions: navigationOptions);
  // }

  Future<dynamic> showLoadingDialog({String? title, String? message}) async {
    _showDialog(
      loadingTag,
      widget: DialogHelper.createAlertDialog(title: title, message: message),
      isDismissible: true,
    );
  }

  void dismissLoadingDialog() => _dismissDialog(loadingTag);

  Future<dynamic> showBottomSheetDialog({
    String? tag,
    Widget? child,
    String? title,
    bool isDismissible = false,
    bool isScrollControlled = false,
    DialogDismissIndicator? indicator,
  }) async {
    return await showModalBottomSheet(
      context: navigatorKey.currentState!.context,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      routeSettings: RouteSettings(name: tag ?? bottomSheetTag),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DialogHelper.createBottomSheetWidget(indicator, title, child);
      },
      elevation: 0,
      backgroundColor: Colors.white,
      constraints: BoxConstraints(
        minHeight: 200,
        maxHeight:
            MediaQuery.of(navigatorKey.currentState!.context).size.height * 0.9,
      ),
    );
  }

  void dismissBottomSheetDialog() => _dismissDialog(bottomSheetTag);

  void _dismissDialog(String tag) => popUntil(tag);

  Future<dynamic> _showDialog(
    String tag, {
    Widget? widget,
    bool isDismissible = false,
  }) async {
    return await showDialog(
      context: navigatorKey.currentState!.context,
      barrierDismissible: isDismissible,
      routeSettings: RouteSettings(name: tag),
      builder: (context) {
        return widget ?? Container();
      },
    );
  }

  Future<dynamic> showCustomDialog(
    String tag, {
    Widget? widget,
    bool isDismissible = false,
  }) async {
    return await showDialog(
      context: navigatorKey.currentState!.context,
      barrierDismissible: isDismissible,
      routeSettings: RouteSettings(name: tag),
      builder: (context) {
        return widget ?? Container();
      },
    );
  }

  Future<dynamic> navigateTo(
    Widget destinationWidget, {
    NavigationOptions? navigationOptions,
  }) async {
    NavigationOptions options = navigationOptions ?? NavigationOptions();

    PageRoute route = MaterialPageRoute(
      settings: RouteSettings(
        name: destinationWidget.runtimeType.toString(),
      ),
      builder: (context) => destinationWidget,
    );

    dynamic result;
    if (options.replace) {
      result = await navigatorKey.currentState?.pushReplacement(route);
    } else {
      result = await navigatorKey.currentState?.push(route);
    }

    return result;
  }

  void pop({Object? result}) async {
    navigatorKey.currentState?.pop(result);
  }

  void popUntil(String tag) {
    navigatorKey.currentState?.popUntil((route) {
      return route.settings.name != tag;
    });
  }

}
