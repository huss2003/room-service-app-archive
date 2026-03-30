import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:room_service_app/core/di/di.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/constants/ticket_status.dart';
import 'package:room_service_app/data/dataSources/local_data_source.dart';
import 'package:room_service_app/data/models/staff_model.dart';
import 'package:room_service_app/data/models/ticket_model.dart';
import 'package:room_service_app/data/models/user_model.dart';
import 'package:room_service_app/presentation/screens/homeScreen/home_screen_provider.dart';
import 'package:room_service_app/presentation/screens/homeScreen/home_screen_state.dart';
import 'package:room_service_app/presentation/screens/homeScreen/widgets/staff_picker_dialog.dart';
import 'package:room_service_app/presentation/screens/homeScreen/widgets/ticket_status_change_confirm_dialog.dart';
import 'package:room_service_app/presentation/widgets/dialog_helper.dart';
import 'package:room_service_app/presentation/widgets/loading_list_widget.dart';
import 'package:room_service_app/presentation/widgets/picker_widget.dart';
import 'package:room_service_app/presentation/widgets/pill_picker_widget.dart';
import 'package:room_service_app/presentation/widgets/rs_app_bar.dart';
import 'package:room_service_app/presentation/widgets/rs_scaffold.dart';
import 'package:room_service_app/presentation/widgets/spacing.dart';
import 'package:room_service_app/presentation/widgets/ticketsListWidget/tickets_list_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeScreenProvider>(
      create: (context) =>
          Injector.resolve<HomeScreenProvider>()..fetchTickets(),
      lazy: false,
      builder: (context, child) {
        return RsScaffold(
          showBackground: true,
          resizeToAvoidBottomInset: true,
          appBar: RsAppBar(
            title: "Room Service",
            elevation: 2,
            trailingActions: [
              AppBarAction(
                iconData: Icons.logout_rounded,
                onTap: () => onLogoutClick(context),
              )
            ],
          ),
          body: _body(context),
        );
      },
    );
  }

  Widget _body(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const VerticalSpacing.m(),
        _filterWidget(context),
        const VerticalSpacing.m(),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async =>
                HomeScreenProvider.of(context).fetchTickets(),
            child: Selector<HomeScreenProvider, HomeScreenState>(
              selector: (context, provider) => provider.state,
              builder: (context, state, child) {
                if (state is LoadingHomeScreenState) {
                  return const LoadingListWidget();
                }

                if (state is ErrorHomeScreenState) {
                  return ListView(
                    children: [
                      Center(
                        child: Text(
                          state.errorMessage,
                          style: const TextStyle(color: AppColors.white),
                        ),
                      )
                    ],
                  );
                }

                if (state is LoadedHomeScreenState) {
                  return TicketsListWidget(
                    tickets: state.tickets,
                    onStatusChangeRequest: (ticket, nextStatus) {
                      onStatusChangeActionClick(context, ticket, nextStatus);
                    },
                    onReassignActionClick: (ticket) {
                      onReassignActionClick(context, ticket);
                    },
                  );
                }

                return Container();
              },
            ),
          ),
        )
      ],
    );
  }

  Widget _filterWidget(BuildContext context) {
    return PillPickerWidget(
      items: List.from(
        filtersForRole().map(
          (s) => PillPickerDataItem(
            title: TicketStatus.getLabel(s),
            value: "$s",
          ),
        ),
      ),
      selectedValues: [
        "${HomeScreenProvider.of(context).ticketStatusFilter}",
      ],
      padding: const EdgeInsets.symmetric(horizontal: 16),
      onSingleSelected: (value) {
        HomeScreenProvider.of(context).updateTicketStatus(int.parse(value));
      },
    );
  }

  void onReassignActionClick(
    BuildContext context,
    TicketModel ticket,
  ) async {
    if (ticket.statusId == null) {
      return;
    }
    StaffModel assignee = await showStaffPicker(context);

    if (!context.mounted) {
      return;
    }

    bool confirmed =
        await HomeScreenProvider.of(context).appRouter.showSimpleAlertDialog(
              title: "Reassign Request",
              message:
                  "Are you sure you want to reassign this request ticket to ${assignee.displayName}?",
              isDismissible: true,
              positiveAction: ActionButton("Yes, Reassign", () {
                HomeScreenProvider.of(context).appRouter.pop(result: true);
              }),
              negativeAction: ActionButton("Cancel", () {
                HomeScreenProvider.of(context).appRouter.pop(result: false);
              }),
            );

    if (!confirmed) {
      return;
    }

    if (!context.mounted) {
      return;
    }

    HomeScreenProvider.of(context).submitTicketStatusChangeRequest(
        ticket, ticket.statusId!,
        assignee: assignee.userid,
        comments: ticket.adminComment ?? "",
        isReassignRequest: true);
  }

  void onStatusChangeActionClick(
    BuildContext context,
    TicketModel ticket,
    int nextStatus,
  ) async {
    if (ticket.statusId == null) {
      return;
    }

    StaffModel? assignee;
    if (nextStatus == TicketStatus.assigned) {
      assignee = await showStaffPicker(context);
    }

    if (!context.mounted) {
      return;
    }

    TicketConfirmationData? data = await showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        constraints: BoxConstraints(
          minHeight: 200,
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        builder: (context) => Padding(
              padding: MediaQuery.of(context).viewInsets,
              child: SingleChildScrollView(
                child: TicketStatusChangeConfirmDialog(
                  fromStatus: ticket.statusId!,
                  toStatus: nextStatus,
                  assigneeName: assignee?.displayName,
                ),
              ),
            ));

    // TicketConfirmationData? data =
    //     await HomeScreenProvider.of(context).appRouter.showBottomSheetDialog(
    //           tag: TicketStatusChangeConfirmDialog.tag,
    //           isDismissible: true,
    //           // isScrollControlled: true,
    //           child: Padding(
    //             padding: MediaQuery.of(context).viewInsets,
    //             child: SingleChildScrollView(
    //               child: TicketStatusChangeConfirmDialog(
    //                 fromStatus: ticket.statusId!,
    //                 toStatus: nextStatus,
    //                 assigneeName: assignee?.displayName,
    //               ),
    //             ),
    //           ),
    //         );

    if (!(data?.success ?? false)) {
      return;
    }
    if (!context.mounted) {
      return;
    }
    HomeScreenProvider.of(context).submitTicketStatusChangeRequest(
      ticket,
      nextStatus,
      assignee: assignee?.userid,
      comments: data?.comments ?? "",
    );
  }

  Future<StaffModel> showStaffPicker(BuildContext context) async {
    StaffModel staff = await HomeScreenProvider.of(context)
        .appRouter
        .showBottomSheetDialog(
          tag: PickerWidget.tag,
          isDismissible: true,
          isScrollControlled: true,
          indicator: DialogDismissIndicator.handle,
          title: "Assign to",
          child: StaffPickerDialog(
            staffMaster: HomeScreenProvider.of(context).staffMaster,
            onStaffSelected: (staffModel) {
              HomeScreenProvider.of(context).appRouter.pop(result: staffModel);
            },
          ),
        );

    return staff;
  }

  void onLogoutClick(BuildContext context) async {
    bool confirmed =
        await HomeScreenProvider.of(context).appRouter.showSimpleAlertDialog(
              title: "Logout",
              message: "Are you sure you want to logout?",
              isDismissible: true,
              positiveAction: ActionButton("Yes, logout", () {
                HomeScreenProvider.of(context).appRouter.pop(result: true);
              }),
              negativeAction: ActionButton("Cancel", () {
                HomeScreenProvider.of(context).appRouter.pop(result: false);
              }),
            );

    if (!confirmed) {
      return;
    }
    if (!context.mounted) {
      return;
    }

    HomeScreenProvider.of(context).logout().then((success) {
      HomeScreenProvider.of(context).appRouter.navigateToRoot();
    });
  }

  List<int> filtersForRole() {
    UserModel? user = Injector.resolve<LocalDataSource>().getUserModel();

    if (user?.isAdminMember() ?? false) {
      List<int> filters = List.from(TicketStatus.all);
      filters.insert(0, TicketStatus.allTickets);
      return filters;
    }

    if (user?.isStaffMember() ?? false) {
      return [
        TicketStatus.allTickets,
        TicketStatus.assigned,
        TicketStatus.completed
      ];
    }

    return [];
  }
}
