import 'package:flutter/material.dart';
import 'package:room_service_app/core/navigation/app_router.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/extensions.dart';
import 'package:room_service_app/presentation/widgets/button.dart';

class PickerDataItem {
  final String? title;
  final String? subtitle;
  final String? value;

  PickerDataItem({
    this.title,
    this.subtitle,
    this.value,
  });
}

class PickerWidget extends StatefulWidget {
  static const String tag = "pickerWidget";

  final String? buttonLabel;
  final bool multiPickerMode;
  final bool showSlidingButton;

  final List<PickerDataItem> items;
  final List<String>? selectedValues;

  final bool buttonRequired;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry itemPadding;

  final void Function(List<String> selectedValue)? onMultiSelected;
  final void Function(String selectedValue)? onSingleSelected;

  const PickerWidget({
    Key? key,
    required this.items,
    this.selectedValues,
    this.buttonLabel,
    this.showSlidingButton = false,
    this.onMultiSelected,
    this.onSingleSelected,
    this.multiPickerMode = false,
    this.buttonRequired = true, // needs `multiPickerMode` to be false
    this.padding = EdgeInsets.zero,
    this.itemPadding = const EdgeInsets.all(8),
  }) : super(key: key);

  @override
  State<PickerWidget> createState() => _PickerWidgetState();
}

class _PickerWidgetState extends State<PickerWidget> {
  late List<String> selectedValues;

  @override
  void initState() {
    super.initState();
    selectedValues = List.from(widget.selectedValues ?? []);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: widget.padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              itemBuilder: (context, index) {
                PickerDataItem item = widget.items[index];
                bool isSelected = selectedValues.contains(item.value);
                return InkWell(
                  onTap: () => _onItemPressed(item.value.toString()),
                  child: Container(
                    padding: widget.itemPadding,
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title.isValid()
                                    ? item.title.toString()
                                    : item.value.toString(),
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                ),
                              ),
                              if (item.subtitle.isValid())
                                const SizedBox(height: 6),
                              if (item.subtitle.isValid())
                                Text(
                                  item.subtitle.toString(),
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.check_circle,
                          color: isSelected
                              ? Colors.orange
                              : (widget.multiPickerMode
                                  ? Colors.grey.withOpacity(0.2)
                                  : Colors.transparent),
                          size: 28,
                        ),
                      ],
                    ),
                  ),
                );
              },
              itemCount: widget.items.length,
            ),
          ),
          const SizedBox(height: 16),
          if (widget.buttonRequired)
            Button(
              label: widget.buttonLabel,
              margin: const EdgeInsets.symmetric(vertical: 8),
              color: AppColors.accent,
              radius: BorderRadius.circular(16),
              onClick: () => _onSubmitPressed(),
            ),
        ],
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

    if (!widget.buttonRequired) {
      _onSubmitPressed();
      return;
    }

    setState(() {});
  }

  void _onSubmitPressed() {
    if (widget.multiPickerMode && widget.onMultiSelected != null) {
      widget.onMultiSelected!(selectedValues);
    } else if (widget.onSingleSelected != null && selectedValues.isNotEmpty) {
      widget.onSingleSelected!(selectedValues[0]);
    }
    try {
      AppRouter.of(context).dismissBottomSheetDialog();
    } catch (e) {}
  }
}
