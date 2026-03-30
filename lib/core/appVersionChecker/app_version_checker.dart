import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:room_service_app/core/appVersionChecker/app_version_model.dart';
import 'package:room_service_app/core/utils/extensions.dart';
import 'package:room_service_app/core/utils/remote_config.dart';
import 'package:url_launcher/url_launcher.dart';

class AppVersionChecker {
  /// Check Version of current app with minimum supported version
  static Future<bool> checkAppVersion(
    BuildContext context, {
    bool showDialog = false,
  }) async {
    if (kIsWeb) {
      return true;
    }

    try {
      Map<String, dynamic>? appLockData = AppRemoteConfig.getAppLockData();
      bool shouldLock = true;
      if (appLockData != null) {
        if (appLockData.containsKey("shouldLock")) {
          shouldLock = appLockData["shouldLock"] ?? true;
        }

        if (!shouldLock) {
          int lockFromVersionCode = appLockData["lockFromVersionCode"] ?? 0;
          PackageInfo packageInfo = await PackageInfo.fromPlatform();
          int currentBuildNumber = int.parse(packageInfo.buildNumber);
          shouldLock = lockFromVersionCode <= currentBuildNumber;
        }
      }

      if (shouldLock && context.mounted) {
        showAppLockDialog(
          context,
          message: appLockData?.containsKey("message") != null
              ? (appLockData?["message"] ?? "Oops")
              : "Oops",
        );
        return false;
      }

      AppVersion? supportVersion = AppRemoteConfig.getSupportAppVersionData();

      bool isUpdated = false;
      if (supportVersion != null && supportVersion.minimumVersionCode != null) {
        // Check current build version and show dialog if necessary
        PackageInfo packageInfo = await PackageInfo.fromPlatform();
        int currentBuildNumber = int.parse(packageInfo.buildNumber);
        isUpdated = supportVersion.minimumVersionCode! <= currentBuildNumber;
      }

      if (showDialog && !isUpdated && context.mounted) {
        showUpdateDialog(context, supportedVersion: supportVersion);
      }
      return isUpdated;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return false;
    }
  }

  /// Show App update dialog
  static void showUpdateDialog(
    BuildContext context, {
    AppVersion? supportedVersion,
  }) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return _appUpdateDialog(context, supportedVersion);
      },
    );
  }

  /// Show App update dialog
  static void showAppLockDialog(
    BuildContext context, {
    String? message,
  }) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        // return _createDialog(context, "${S.string.notice}", message, "${S.string.okay}", () {});
        return _createDialog(context, "Notice", message, "Okay", () {});
      },
    );
  }

  /// App update dialog widget
  static Widget _appUpdateDialog(
    BuildContext context,
    AppVersion? supportedVersion,
  ) {
    return _createDialog(
      context,
      "New Version Available",
      "Please download the latest version to continue using the app.",
      "Update",
      () {
        if ((supportedVersion?.storeLink).isValid()) {
          _openStore(url: supportedVersion?.storeLink);
        }
      },
    );
  }

  /// Helper Function - Launch store url
  static Future<void> _openStore({String? url}) async {
    if (url.isValid()) {
      await launchUrl(Uri.parse(url!));
    } else {
      throw 'Could not launch $url';
    }
  }

  static Widget _createDialog(
    BuildContext context,
    String? title,
    String? message,
    String? buttonLabel,
    Function()? onActionClick,
  ) {
    return AlertDialog(
      title: Text(title ?? ""),
      content: Text(message ?? ""),
      actions: <Widget>[
        ElevatedButton(
          child: Text(buttonLabel ?? ""),
          onPressed: () {
            if (onActionClick != null) {
              onActionClick();
            }
          },
        ),
      ],
    );
  }
}
