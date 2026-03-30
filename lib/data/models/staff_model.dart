class StaffModel {
  int? userid;
  String? displayName;
  String? photo;
  int? requestCount;

  StaffModel({
    this.userid,
    this.displayName,
    this.photo,
    this.requestCount,
  });

  StaffModel.fromJson(Map<String, dynamic> json) {
    userid = json['userid'];
    displayName = json['displayname'];
    photo = json['photo'];
    requestCount = json['requestcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['userid'] = userid;
    data['displayname'] = displayName;
    data['photo'] = photo;
    data['requestcount'] = requestCount;
    return data;
  }
}
