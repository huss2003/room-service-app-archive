class AppVersion {
  static const TAG = "app_version";

  int? minimumVersionCode;
  String? minimumVersionName;
  String? storeLink;

  AppVersion.fromJson(Map<String, dynamic> json) {
    this.minimumVersionCode = json["minimum_version_code"];
    this.minimumVersionName = json["minimum_version_name"];
    this.storeLink = json["store_link"];
  }
}
