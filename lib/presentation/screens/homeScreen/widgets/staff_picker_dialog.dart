import 'package:flutter/material.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/extensions.dart';
import 'package:room_service_app/data/models/staff_model.dart';
import 'package:room_service_app/presentation/widgets/picker_widget.dart';
import 'package:room_service_app/presentation/widgets/text_input_field.dart';

class StaffPickerDialog extends StatefulWidget {
  final Map<int, StaffModel> staffMaster;
  final void Function(StaffModel selectedStaff)? onStaffSelected;

  const StaffPickerDialog({
    super.key,
    required this.staffMaster,
    this.onStaffSelected,
  });

  @override
  State<StaffPickerDialog> createState() => _StaffPickerDialogState();
}

class _StaffPickerDialogState extends State<StaffPickerDialog> {
  late ValueNotifier<List<StaffModel>> staffList;

  @override
  void initState() {
    super.initState();
    staffList = ValueNotifier(
      List<StaffModel>.from(widget.staffMaster.values),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextInputField(
            keyboardType: TextInputType.name,
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: AppColors.grey,
            ),
            hintPlaceholder: "Search",
            hintTextColor: AppColors.lightGrey,
            textColor: AppColors.black,
            onChanged: (v) => search(v),
          ),
        ),
        ValueListenableBuilder(
          valueListenable: staffList,
          builder: (context, list, child) {
            return PickerWidget(
              items: List.from(
                list.map(
                  (s) => PickerDataItem(
                    title: s.displayName,
                    value: "${s.userid}",
                  ),
                ),
              ),
              selectedValues: const [],
              buttonRequired: false,
              itemPadding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
              onSingleSelected: (value) {
                StaffModel? s = widget.staffMaster[int.parse(value)];
                if (widget.onStaffSelected != null) {
                  widget.onStaffSelected!(s!);
                }
              },
            );
          },
        ),
      ],
    );
  }

  void search(String searchTerm) {
    List<StaffModel> allStaff = List<StaffModel>.from(
      widget.staffMaster.values,
    );

    if(!searchTerm.isValid()) {
      staffList.value = allStaff;
      return;
    }

    staffList.value = List<StaffModel>.from(allStaff.where(
      (s) {
        return ((s.displayName?.toLowerCase().contains(searchTerm.toLowerCase()) ?? false) ||
          "${s.userid}".contains(searchTerm.toLowerCase()));
      },
    ));
  }
}
