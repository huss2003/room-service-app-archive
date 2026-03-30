import 'package:room_service_app/core/networking/api_client.dart';
import 'package:room_service_app/core/networking/http_client.dart';
import 'package:room_service_app/data/models/ticket_model.dart';

class TicketsRemoteDataSource {
  final ApiClient httpClient;

  TicketsRemoteDataSource(this.httpClient);

  Future<List<TicketModel>> fetchTickets(statusFilter) async {
    List<TicketModel> data = await httpClient.post<List<TicketModel>>(
      "Request/GetRequestListForAdminMobile",
      body: {
        "id": statusFilter,
      },
      parser: (Map<String, dynamic> res) {
        List<TicketModel> r = [];
        if (res.containsKey("result") && res["result"] is List) {
          r = List<TicketModel>.from(
            res["result"].map((e) => TicketModel.fromJson(e)),
          );
        }
        return r;
      },
    );
    return data;
  }

  Future<bool> updateTicketStatus(
    int ticketId,
    int? assigneeId,
    int currentStatus,
    int newStatus,
    String comments,
  ) async {
    Map<String, dynamic> body = {
      "requestid": ticketId,
      "currentstatusid": currentStatus,
      "comment": comments,
      "statusid": newStatus,
    };
    if (assigneeId != null) {
      body["requestassignto"] = assigneeId;
    }
    bool user = await httpClient.post<bool>(
      "Request/m_ChangeRequestStatus",
      body: body,
      parser: (dynamic res) {
        if (res != null &&
            res["result"] != null &&
            res["result"]["status"] != null) {
          if (res["result"]["status"] == 1) {
            return true;
          }
          return false;
        }
        throw SHttpException(402, "Unauthorised");
      },
    );

    return user;
  }
}
