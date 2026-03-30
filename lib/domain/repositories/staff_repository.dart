import 'package:room_service_app/core/networking/http_client.dart';
import 'package:room_service_app/data/dataSources/remoteDataSources/staff_remote_data_source.dart';
import 'package:room_service_app/data/models/staff_model.dart';

class StaffRepository {
  final StaffRemoteDataSource _remoteDataSource;

  StaffRepository(this._remoteDataSource);

  Future<List<StaffModel>> fetchStaffMembers() async {
    List<StaffModel> staffMembers = await _remoteDataSource.fetchStaffMembers();

    if (staffMembers.isEmpty) {
      throw SHttpException(404, "No staff members found.");
    }

    return staffMembers;
  }
}
