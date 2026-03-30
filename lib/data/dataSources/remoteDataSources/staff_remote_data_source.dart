import 'package:room_service_app/core/networking/api_client.dart';
import 'package:room_service_app/data/models/staff_model.dart';

class StaffRemoteDataSource {
  final ApiClient httpClient;

  StaffRemoteDataSource(this.httpClient);

  Future<List<StaffModel>> fetchStaffMembers() async {
    List<StaffModel> data = await httpClient.get<List<StaffModel>>(
      "Staff/GetStaffList",
      body: {},
      parser: (Map<String, dynamic> res) {
        List<StaffModel> r = [];
        if (res.containsKey("result") &&
            res["result"] is List) {
          r = List<StaffModel>.from(
            res["result"].map((e) => StaffModel.fromJson(e)),
          );
        }
        return r;
      },
    );
    return data;
  }
}
