import 'package:room_service_app/core/networking/http_client.dart';
import 'package:room_service_app/data/dataSources/remoteDataSources/tickets_remote_data_source.dart';
import 'package:room_service_app/data/models/ticket_model.dart';

class TicketsRepository {
  final TicketsRemoteDataSource _remoteDataSource;

  TicketsRepository(this._remoteDataSource);

  Future<List<TicketModel>> fetchTickets(int statusFilter) async {
    List<TicketModel> tickets =
        await _remoteDataSource.fetchTickets(statusFilter);

    if (tickets.isEmpty) {
      throw SHttpException(404, "No tickets found.");
    }

    return tickets;
  }

  Future<bool> updateTicketStatus(
    TicketModel ticket,
    int newStatus,
    int? assigneeId,
    String comments,
  ) async {
    bool success = await _remoteDataSource.updateTicketStatus(
      ticket.requestId!,
      assigneeId,
      ticket.statusId!,
      newStatus,
      comments,
    );
    return success;
  }
}
