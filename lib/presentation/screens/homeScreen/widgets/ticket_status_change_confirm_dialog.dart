import 'package:flutter/material.dart';
import 'package:room_service_app/core/di/di.dart';
import 'package:room_service_app/core/navigation/app_router.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/constants/ticket_status.dart';
import 'package:room_service_app/core/utils/extensions.dart';
import 'package:room_service_app/presentation/widgets/button.dart';
import 'package:room_service_app/presentation/widgets/pill_widget.dart';
import 'package:room_service_app/presentation/widgets/spacing.dart';
import 'package:room_service_app/presentation/widgets/text_input_field.dart';

class TicketConfirmationData {
  final bool success;
  final String comments;

  TicketConfirmationData({
    required this.success,
    required this.comments,
  });
}

class TicketStatusChangeConfirmDialog extends StatefulWidget {
  static const String tag = "ticketStatusChangeConfirmDialog";

  final int fromStatus;
  final int toStatus;
  final String? assigneeName;

  const TicketStatusChangeConfirmDialog({
    Key? key,
    required this.fromStatus,
    required this.toStatus,
    this.assigneeName,
  }) : super(key: key);

  @override
  State<TicketStatusChangeConfirmDialog> createState() => _TicketStatusChangeConfirmDialogState();
}

class _TicketStatusChangeConfirmDialogState extends State<TicketStatusChangeConfirmDialog> {
  late final TextEditingController commentsController;

  @override
  void initState() {
    super.initState();
    commentsController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        // mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Are you sure?",
            style: TextStyle(
              color: AppColors.black,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const VerticalSpacing.l(),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              PillWidget(
                label: TicketStatus.getLabel(widget.fromStatus).toUpperCase(),
                color: AppColors.accent2,
                borderColor: Colors.transparent,
                fontSize: 10,
                textColor: AppColors.white,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: const Icon(
                  Icons.arrow_right_alt,
                  size: 24,
                ),
              ),
              PillWidget(
                label: TicketStatus.getLabel(widget.toStatus).toUpperCase(),
                color: AppColors.accent2,
                borderColor: Colors.transparent,
                fontSize: 10,
                textColor: AppColors.white,
              ),
            ],
          ),
          const VerticalSpacing.l(),
          const Text(
            "You cannot undo this action.",
            style: TextStyle(
              color: AppColors.darkGrey,
              fontWeight: FontWeight.normal,
            ),
          ),
          if (widget.assigneeName.isValid()) const VerticalSpacing.n(),
          if (widget.assigneeName.isValid())
            Text(
              "(Assignee: ${widget.assigneeName})",
              style: const TextStyle(
                color: AppColors.darkGrey,
                fontWeight: FontWeight.normal,
              ),
            ),
          if (widget.toStatus == TicketStatus.assigned) const VerticalSpacing.l(),
          if (widget.toStatus == TicketStatus.assigned)
            TextInputField(
              hint: "Comments",
              keyboardType: TextInputType.text,
              controller: commentsController,
              textColor: AppColors.black,
              hintTextColor: AppColors.grey,
            ),
          const VerticalSpacing.xl(),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: Button(
                  label: "No, wait",
                  color: AppColors.lightGrey.withOpacity(0.7),
                  padding: const EdgeInsets.all(12),
                  textColor: AppColors.darkGrey.withOpacity(0.7),
                  radius: BorderRadius.circular(16),
                  onClick: () {
                    Injector.resolve<AppRouter>().pop(
                      result: TicketConfirmationData(
                        success: false,
                        comments: commentsController.text,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Button(
                  label: "Yes, sure",
                  color: AppColors.accent,
                  padding: const EdgeInsets.all(12),
                  radius: BorderRadius.circular(16),
                  onClick: () {
                    Injector.resolve<AppRouter>().pop(
                      result: TicketConfirmationData(
                        success: true,
                        comments: commentsController.text,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
