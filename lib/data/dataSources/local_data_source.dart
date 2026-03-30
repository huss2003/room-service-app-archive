import 'dart:convert';

import 'package:room_service_app/core/utils/extensions.dart';
import 'package:room_service_app/data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalDataSource {
  static const String _userModelKey = "userModelKey";

  late final SharedPreferences prefs;

  Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  Future<bool> setUserModel(UserModel userModel) async {
    return prefs.setString(_userModelKey, jsonEncode(userModel.toJson()));
  }

  UserModel? getUserModel() {
    try {
      String? userString = prefs.getString(_userModelKey);
      if (userString.isValid()) {
        return UserModel.fromJson(jsonDecode(userString!));
      }
      return null;
    } catch (error) {
      return null;
    }
  }

  Future<bool> clearUserData() async {
    await prefs.remove(_userModelKey);
    return true;
  }
}
