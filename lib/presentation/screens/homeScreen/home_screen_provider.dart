import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:room_service_app/core/di/di.dart';
import 'package:room_service_app/core/navigation/app_router.dart';
import 'package:room_service_app/core/networking/http_client.dart';
import 'package:room_service_app/core/utils/constants/ticket_status.dart';
import 'package:room_service_app/data/dataSources/local_data_source.dart';
import 'package:room_service_app/data/models/staff_model.dart';
import 'package:room_service_app/data/models/ticket_model.dart';
import 'package:room_service_app/data/models/user_model.dart';
import 'package:room_service_app/domain/repositories/authentication_repository.dart';
import 'package:room_service_app/domain/repositories/staff_repository.dart';
import 'package:room_service_app/domain/repositories/tickets_repository.dart';
import 'package:room_service_app/presentation/screens/homeScreen/home_screen_state.dart';
import 'package:room_service_app/presentation/widgets/dialog_helper.dart';

class HomeScreenProvider extends ChangeNotifier {
  final AuthenticationRepository _authRepo;
  final StaffRepository _staffRepo;
  final TicketsRepository _ticketsRepo;
  final AppRouter appRouter;

  /// Data
  Map<int, StaffModel> staffMaster = {};
  int ticketStatusFilter = TicketStatus.assigned;

  /// State
  HomeScreenState state = InitialHomeScreenState();

  factory HomeScreenProvider.of(context) =>
      Provider.of<HomeScreenProvider>(context, listen: false);

  HomeScreenProvider(this._authRepo, this._staffRepo, this._ticketsRepo, this.appRouter) {
    List<String> roles = Injector.resolve<LocalDataSource>().getUserModel()?.getRoles() ?? [];
    if(roles.isNotEmpty && roles.contains("Admin")) {
      ticketStatusFilter = TicketStatus.unAssigned;
    }
  }

  void updateTicketStatus(int newStatus) {
    ticketStatusFilter = newStatus;
    notifyListeners();
    fetchTickets();
  }

  Future<void> fetchTickets() async {
    try {
      state = LoadingHomeScreenState();
      notifyListeners();

      List<StaffModel> staffList = await _staffRepo.fetchStaffMembers();
      for (StaffModel s in staffList) {
        staffMaster[s.userid!] = s;
      }

      List<TicketModel> tickets = await _ticketsRepo.fetchTickets(
        ticketStatusFilter,
      );

      state = LoadedHomeScreenState(tickets);
      notifyListeners();
    } catch (e) {
      String errorMessage = e.toString();
      if (e is SHttpException) {
        errorMessage = e.message ?? "Unknown Error";
      }
      if (kDebugMode) {
        print(errorMessage);
      }
      state = ErrorHomeScreenState(errorMessage);
      notifyListeners();
    }
  }

  Future<void> submitTicketStatusChangeRequest(
    TicketModel ticket,
    int nextStatus, {
    String? comments,
    int? assignee,
    bool isReassignRequest = false,
  }) async {
    try {
      appRouter.showLoadingDialog(
        title: isReassignRequest ? "Reassigning" : "Changing Status",
      );

      bool success = await _ticketsRepo.updateTicketStatus(
        ticket,
        nextStatus,
        assignee,
        comments ?? "",
      );

      appRouter.dismissLoadingDialog();
      if (success) {
        await appRouter.showSimpleAlertDialog(
          title: "Success",
          message: isReassignRequest
              ? "Reassigned successfully"
              : "Status changed successfully",
          positiveAction: ActionButton("Thanks", () => appRouter.pop()),
        );
        fetchTickets();
        return;
      }
      appRouter.showSimpleAlertDialog(
        title: "Error",
        message: isReassignRequest
            ? "Error reassigning. Please try again."
            : "Error changing status. Please try again.",
        positiveAction: ActionButton("Okay", () => appRouter.pop()),
      );
    } catch (e) {
      String errorMessage = e.toString();
      if (e is SHttpException) {
        errorMessage = e.message ?? "Unknown Error";
      }
      if (kDebugMode) {
        print(errorMessage);
      }
      appRouter.dismissLoadingDialog();
      appRouter.showSimpleAlertDialog(
        title: "Error",
        message: errorMessage,
        positiveAction: ActionButton("Okay", () => appRouter.pop()),
      );
    }
  }

  Future<bool> logout()async {
    return await _authRepo.logout();
  }
}
