import 'package:flutter/material.dart';
import 'package:room_service_app/core/di/di.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/constants/ticket_status.dart';
import 'package:room_service_app/core/utils/extensions.dart';
import 'package:room_service_app/data/dataSources/local_data_source.dart';
import 'package:room_service_app/data/models/ticket_model.dart';
import 'package:room_service_app/presentation/widgets/button.dart';
import 'package:room_service_app/presentation/widgets/spacing.dart';
import 'package:room_service_app/presentation/widgets/ticketsListWidget/widgets/info_widget.dart';

class TicketWidget extends StatelessWidget {
  final TicketModel ticket;
  final void Function(int nextStatus)? onStatusChangeRequest;
  final void Function()? onReassignActionClick;

  const TicketWidget({
    super.key,
    required this.ticket,
    this.onStatusChangeRequest,
    this.onReassignActionClick,
  });

  @override
  Widget build(BuildContext context) {
    String date = ticket.serviceDate!
        .parseCustomAsDate()
        .formatDate(defaultValue: "${ticket.serviceDate}");

    bool isAdmin =
        Injector.resolve<LocalDataSource>().getUserModel()?.isAdminMember() ??
            false;

    Color statusColor = AppColors.black;
    if(ticket.statusId == TicketStatus.unAssigned) {
      statusColor = Colors.redAccent;
    } else if(ticket.statusId == TicketStatus.assigned) {
      statusColor = Colors.orange;
    } else if(ticket.statusId == TicketStatus.completed) {
      statusColor = Colors.green;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: InfoWidget(
                  title: "Request Number",
                  value: "${ticket.requestNumber}",
                ),
              ),
              Expanded(
                child: InfoWidget(
                  title: "Status",
                  value: "${ticket.statusName}",
                  valueColor: statusColor,
                ),
              ),
            ],
          ),
          const VerticalSpacing.m(),
          InfoWidget(
            title: "Request Type",
            value: "${ticket.serviceName}",
          ),
          const VerticalSpacing.m(),
          InfoWidget(
            title: "Visitor Name",
            value: "${ticket.visitorName}",
          ),
          const VerticalSpacing.m(),
          Row(
            children: [
              Expanded(
                child: InfoWidget(
                  title: "Room Number",
                  value: "${ticket.roomNumber}",
                ),
              ),
              Expanded(
                child: InfoWidget(
                  title: "Schedule Time",
                  value: "${ticket.serviceTime}",
                ),
              ),
            ],
          ),
          const VerticalSpacing.m(),
          InfoWidget(
            title: "Visitor Comments",
            value: "${ticket.comment}",
          ),
          const VerticalSpacing.m(),
          InfoWidget(
            title: "Admin Comments",
            value: "${ticket.adminComment}",
          ),
          const VerticalSpacing.m(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(
                child: InfoWidget(
                  title: "Request Assigned to",
                  value: "${ticket.requestAssignedTo}",
                ),
              ),
              if (isAdmin && ticket.statusId == TicketStatus.assigned)
                const HorizontalSpacing.n(),
              if (isAdmin && ticket.statusId == TicketStatus.assigned)
                Button(
                  onClick: () {
                    if (onReassignActionClick != null) {
                      onReassignActionClick!();
                    }
                  },
                  label: "Reassign",
                  padding: const EdgeInsets.symmetric(
                    vertical: 2,
                    horizontal: 6,
                  ),
                  fontSize: 12,
                  radius: BorderRadius.circular(4),
                  shadow: const BoxShadow(color: AppColors.transparent),
                  borderColor: AppColors.grey,
                  color: AppColors.transparent,
                  textColor: AppColors.grey,
                  iconData: Icons.edit,
                  iconSize: 12,
                ),
            ],
          ),
          const VerticalSpacing.m(),
          Row(
            children: [
              const Icon(
                Icons.access_time,
                color: AppColors.grey,
                size: 18,
              ),
              const HorizontalSpacing.s(),
              Text(
                "${ticket.createdOn}",
                style: const TextStyle(
                  color: AppColors.grey,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const VerticalSpacing.xl(),
          Row(
            children: [
              Expanded(child: _secondaryAction()),
              const HorizontalSpacing.m(),
              Expanded(child: _primaryAction()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _primaryAction() {
    int nextStatusId = TicketStatus.getNextAction(ticket.statusId ?? -1);
    if (nextStatusId == -1) {
      return const SizedBox.shrink();
    }

    bool isUserPermitted = Injector.resolve<LocalDataSource>()
            .getUserModel()
            ?.isUserPermittedAction(nextStatusId) ??
        false;
    if (!isUserPermitted) {
      return const SizedBox.shrink();
    }

    String actionLabel = TicketStatus.getActionName(nextStatusId);

    return Button(
      label: actionLabel,
      padding: const EdgeInsets.all(8),
      color: AppColors.accent,
      radius: const BorderRadius.all(Radius.circular(120)),
      shadow: const BoxShadow(color: AppColors.transparent),
      onClick: () {
        if (onStatusChangeRequest != null) {
          onStatusChangeRequest!(nextStatusId);
        }
      },
    );
  }

  Widget _secondaryAction() {
    bool canCancel = TicketStatus.canCancelTicket(ticket.statusId ?? -1);
    if (!canCancel) {
      return const SizedBox.shrink();
    }

    bool isUserPermitted = Injector.resolve<LocalDataSource>()
            .getUserModel()
            ?.isUserPermittedAction(TicketStatus.cancelled) ??
        false;
    if (!isUserPermitted) {
      return const SizedBox.shrink();
    }

    return Button(
      label: "Cancel",
      padding: const EdgeInsets.all(8),
      color: AppColors.transparent,
      radius: const BorderRadius.all(Radius.circular(120)),
      shadow: const BoxShadow(color: AppColors.transparent),
      textColor: AppColors.grey,
      borderColor: AppColors.lightGrey,
      onClick: () {
        if (onStatusChangeRequest != null) {
          onStatusChangeRequest!(TicketStatus.cancelled);
        }
      },
    );
  }
}
