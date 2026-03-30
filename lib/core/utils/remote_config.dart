import 'dart:convert';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:room_service_app/core/appVersionChecker/app_version_model.dart';


class AppRemoteConfig {
  static Future<void> fetchRemoteConfig() async {
    FirebaseRemoteConfig remoteConfig = FirebaseRemoteConfig.instance;

    await remoteConfig.ensureInitialized();

    await remoteConfig.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: const Duration(seconds: 10),
      minimumFetchInterval: const Duration(minutes: 1),
    ));

    await remoteConfig.fetchAndActivate().catchError((error) {
      print("Fetch Error: $error");
      return true;
    });
  }

  static Map<String, dynamic>? getAppLockData() {
    String remoteConfigResponse = FirebaseRemoteConfig.instance.getString("dev_lock");
    return jsonDecode(remoteConfigResponse);
  }

  static AppVersion? getSupportAppVersionData() {
    String remoteConfigResponse =
    FirebaseRemoteConfig.instance.getString(AppVersion.TAG);

    AppVersion supportVersion;

    try {
      supportVersion = AppVersion.fromJson(
        jsonDecode(remoteConfigResponse),
      );
      return supportVersion;
    } on Exception {
      return null;
    }
  }
}
