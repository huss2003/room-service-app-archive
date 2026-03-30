import 'package:room_service_app/core/utils/constants/ticket_status.dart';
import 'package:room_service_app/core/utils/extensions.dart';

class UserModel {
  int? id;
  String? userName;
  String? password;
  String? token;
  String? fcmToken;
  String? name;
  String? roleName;
  int? expiresIn;
  String? url;
  String? photo;
  List<RList>? rList;

  UserModel({
    this.id,
    this.userName,
    this.password,
    this.token,
    this.fcmToken,
    this.name,
    this.roleName,
    this.expiresIn,
    this.url,
    this.photo,
    this.rList,
  });

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userName = json['userName'];
    password = json['password'];
    token = json['token'];
    fcmToken = json['fcmtoken'];
    name = json['name'];
    roleName = json['roleName'];
    expiresIn = json['expiresin'];
    url = json['url'];
    photo = json['photo'];
    if (json['rList'] != null) {
      rList = <RList>[];
      json['rList'].forEach((v) {
        rList!.add(RList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['userName'] = userName;
    data['password'] = password;
    data['token'] = token;
    data['fcmtoken'] = fcmToken;
    data['name'] = name;
    data['roleName'] = roleName;
    data['expiresin'] = expiresIn;
    data['url'] = url;
    data['photo'] = photo;
    if (rList != null) {
      data['rList'] = rList!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  List<String> getRoles(){
    if (rList == null || rList!.isEmpty) {
      return [];
    }

    List<String> roles = [];
    for (RList r in rList!) {
      if (r.roleName.isValid()) {
        roles.add(r.roleName!);
      }
    }
    return roles;
  }

  bool checkRole(String role) {
    if (rList == null || rList!.isEmpty) {
      return false;
    }

    for (String r in getRoles()) {
      if (r == role) {
        return true;
      }
    }
    return false;
  }

  bool isStaffMember() => checkRole("Staff");

  bool isAdminMember() => checkRole("Admin");

  bool isUserPermittedAction(int nextTicketStatus) {
    List<String> roles = getRoles();
    for (String r in roles) {
      List<int> allowedActions = TicketStatus.allowedActionsForRole[r] ?? [];
      if (allowedActions.contains(nextTicketStatus)) {
        return true;
      }
    }
    return false;
  }
}

class RList {
  String? roleName;

  RList({this.roleName});

  RList.fromJson(Map<String, dynamic> json) {
    roleName = json['roleName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['roleName'] = roleName;
    return data;
  }
}
