import 'package:flutter/material.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/presentation/widgets/picker_widget.dart';
import 'package:room_service_app/presentation/widgets/spacing.dart';
import 'package:room_service_app/presentation/widgets/text_input_field.dart';

class PickerDialog extends StatefulWidget {
  final List<PickerDataItem> items;
  final String? selectedItem;
  final void Function(String value)? onItemSelected;

  const PickerDialog({
    Key? key,
    required this.items,
    this.selectedItem,
    this.onItemSelected,
  }) : super(key: key);

  @override
  State<PickerDialog> createState() => _PickerDialogState();
}

class _PickerDialogState extends State<PickerDialog> {
  List<PickerDataItem> filteredItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems = widget.items;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const VerticalSpacing.n(),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: TextInputField(
            borderRadius: BorderRadius.circular(12),
            enabledBorderColor: AppColors.lightGrey,
            hintPlaceholder: "Search",
            fillColor: AppColors.white,
            keyboardType: TextInputType.emailAddress,
            onChanged: (value) {
              filteredItems = List.from(
                widget.items.where(
                    (e) => (e.title ?? "").toLowerCase().contains(value) || (e.value ?? "").toLowerCase().contains(value)),
              );
              print(filteredItems);
              setState(() {});
            },
          ),
        ),
        // const Padding(
        //   padding: EdgeInsets.symmetric(horizontal: 24),
        //   child: Text(
        //     "Select an existing organisation:",
        //     style: TextStyle(
        //       color: AppColors.primary2,
        //       fontSize: 18,
        //       fontWeight: FontWeight.bold,
        //     ),
        //     textAlign: TextAlign.start,
        //   ),
        // ),
        const VerticalSpacing.m(),
        Expanded(
          child: PickerWidget(
            items: filteredItems,
            selectedValues: [widget.selectedItem ?? ""],
            buttonRequired: false,
            itemPadding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 12,
            ),
            onSingleSelected: (value) {
              if (widget.onItemSelected != null) {
                widget.onItemSelected!(value);
              }
            },
          ),
        ),
      ],
    );
  }
}
