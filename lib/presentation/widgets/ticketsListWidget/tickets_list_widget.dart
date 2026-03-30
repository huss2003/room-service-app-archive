import 'package:flutter/material.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/data/models/ticket_model.dart';
import 'package:room_service_app/presentation/widgets/pill_widget.dart';
import 'package:room_service_app/presentation/widgets/spacing.dart';
import 'package:room_service_app/presentation/widgets/ticketsListWidget/ticket_widget.dart';

class TicketsListWidget extends StatelessWidget {
  final List<TicketModel> tickets;
  final void Function(
    TicketModel ticket,
    int nextStatus,
  )? onStatusChangeRequest;
  final void Function(TicketModel ticket)? onReassignActionClick;

  const TicketsListWidget({
    super.key,
    required this.tickets,
    this.onStatusChangeRequest,
    this.onReassignActionClick,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: PillWidget(
            label:
                "Total Request${tickets.length > 1 ? "s" : "s"}: ${tickets.length}",
            radius: 120,
            color: AppColors.accent.withOpacity(0.6),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            fontSize: 12,
            borderColor: AppColors.transparent,
            textColor: AppColors.white,
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            separatorBuilder: (context, index) => const VerticalSpacing.m(),
            itemBuilder: (context, index) {
              TicketModel t = tickets[index];
              return TicketWidget(
                ticket: t,
                onStatusChangeRequest: (nextStatus) {
                  if (onStatusChangeRequest != null) {
                    onStatusChangeRequest!(t, nextStatus);
                  }
                },
                onReassignActionClick: () {
                  if (onReassignActionClick != null) {
                    onReassignActionClick!(t);
                  }
                },
              );
            },
            itemCount: tickets.length,
          ),
        ),
      ],
    );
  }
}
