import 'package:flutter/material.dart';
import 'package:room_service_app/core/navigation/app_router.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/presentation/widgets/dialog_helper.dart';
import 'package:room_service_app/presentation/widgets/picker_dialog.dart';
import 'package:room_service_app/presentation/widgets/picker_widget.dart';
import 'package:room_service_app/presentation/widgets/text_input_field.dart';

class PickerInputField extends StatefulWidget {
  final String hint;
  final String? pickerTitle;
  final String? selectedValue;
  final List<PickerDataItem> items;
  final void Function(String value)? onItemSelected;
  final Color? borderColor;
  final EdgeInsetsGeometry? contentPadding;
  final TextEditingController? controller;

  const PickerInputField({
    super.key,
    required this.hint,
    this.pickerTitle,
    this.selectedValue,
    required this.items,
    this.onItemSelected,
    this.controller,
    this.borderColor,
    this.contentPadding,
  });

  @override
  State<PickerInputField> createState() => _PickerInputFieldState();
}

class _PickerInputFieldState extends State<PickerInputField> {

  String selectedValue = "";
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.selectedValue ?? "";
    controller = widget.controller ?? TextEditingController();
    controller.text = _getSelectedName();
  }

  @override
  Widget build(BuildContext context) {
    return TextInputField(
      hint: widget.hint,
      readOnly: true,
      enabledBorderColor: widget.borderColor ?? AppColors.lightGrey,
      focusedBorderColor: widget.borderColor ?? AppColors.lightGrey,
      onTap: () => _showPickerDialog(context),
      suffixIcon: const Icon(
        Icons.keyboard_arrow_down_rounded,
        color: AppColors.grey,
      ),
      contentPadding: widget.contentPadding,
      controller: controller,
    );
  }

  void _showPickerDialog(BuildContext context) async {
    await AppRouter.of(context).showBottomSheetDialog(
      tag: PickerWidget.tag,
      isDismissible: true,
      isScrollControlled: true,
      indicator: DialogDismissIndicator.handle,
      title: widget.pickerTitle,
      child: PickerDialog(
        selectedItem: selectedValue,
        onItemSelected: (value) {
          selectedValue = value;
          controller.text = _getSelectedName();
          if (widget.onItemSelected != null) {
            widget.onItemSelected!(value);
          }
        },
        items: widget.items,
      ),
    );
    if (context.mounted) {
      FocusScope.of(context).requestFocus(FocusNode());
    }
  }

  String _getSelectedName() {
    for (PickerDataItem i in widget.items) {
      if (i.value == selectedValue) {
        return i.title ?? selectedValue;
      }
    }
    return selectedValue;
  }
}
