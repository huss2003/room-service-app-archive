import 'package:flutter/material.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/extensions.dart';
import 'package:room_service_app/presentation/widgets/pill_widget.dart';
import 'package:room_service_app/presentation/widgets/spacing.dart';

class PillPickerDataItem {
  final String? title;
  final String? value;

  PillPickerDataItem({
    this.title,
    this.value,
  });
}

class PillPickerWidget extends StatefulWidget {
  static const String tag = "pickerWidget";

  final String? buttonLabel;
  final bool multiPickerMode;

  final List<PillPickerDataItem> items;
  final List<String>? selectedValues;

  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry itemPadding;

  final void Function(List<String> selectedValue)? onMultiSelected;
  final void Function(String selectedValue)? onSingleSelected;

  const PillPickerWidget({
    Key? key,
    required this.items,
    this.selectedValues,
    this.buttonLabel,
    this.onMultiSelected,
    this.onSingleSelected,
    this.multiPickerMode = false,
    this.padding = EdgeInsets.zero,
    this.itemPadding = const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
  }) : super(key: key);

  @override
  State<PillPickerWidget> createState() => _PillPickerWidgetState();
}

class _PillPickerWidgetState extends State<PillPickerWidget> {
  late List<String> selectedValues;

  @override
  void initState() {
    super.initState();
    selectedValues = List.from(widget.selectedValues ?? []);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ListView.separated(
        shrinkWrap: true,
        padding: widget.padding,
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => const HorizontalSpacing.n(),
        itemBuilder: (context, index) {
          PillPickerDataItem item = widget.items[index];
          return _pillOption(item);
        },
        itemCount: widget.items.length,
      ),
    );
  }

  Widget _pillOption(PillPickerDataItem item) {
    bool isSelected = selectedValues.contains(item.value);
    return Center(
      child: InkWell(
        onTap: () => _onItemPressed(item.value.toString()),
        child: PillWidget(
          padding: widget.itemPadding,
          label: item.title.isValid()
              ? item.title.toString()
              : item.value.toString(),
          radius: 120,
          textColor: isSelected
              ? AppColors.white.withOpacity(0.99)
              : AppColors.white.withOpacity(0.7),
          color: isSelected
              ? AppColors.accent2
              : AppColors.white.withOpacity(0.15),
          borderColor: AppColors.transparent,
          // borderColor: isSelected ? AppColors.accent2 : AppColors.white.withOpacity(0.6),
        ),
      ),
    );
  }

  void _onItemPressed(String value) {
    if (widget.multiPickerMode) {
      /// Multi picker mode - toggle item selected/unSelected
      if (selectedValues.contains(value)) {
        selectedValues.remove(value);
      } else {
        selectedValues.add(value);
      }
    } else {
      /// Single picker mode
      selectedValues = [value];
    }

    _onSubmitPressed();

    setState(() {});
  }

  void _onSubmitPressed() {
    if (widget.multiPickerMode && widget.onMultiSelected != null) {
      widget.onMultiSelected!(selectedValues);
    } else if (widget.onSingleSelected != null && selectedValues.isNotEmpty) {
      widget.onSingleSelected!(selectedValues[0]);
    }
  }
}
