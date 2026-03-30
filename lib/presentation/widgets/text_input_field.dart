import 'package:flutter/material.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';

class TextInputField extends StatefulWidget {
  final String? hint;
  final String? hintPlaceholder;
  final double? floatingLabelFontSize;
  final String? overheadLabel;
  final bool obscureText;
  final bool obscureTextToggle;
  final int maxLines;
  final int minLines;
  final Widget? prefixWidget;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final int? maxLength;
  final TextEditingController? controller;
  final bool readOnly;
  final String? errorText;
  final Color? enabledBorderColor;
  final Color? focusedBorderColor;
  final Color? fillColor;
  final Color? shadowColor;
  final Color? hintTextColor;
  final Color? textColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final void Function()? onTap;
  final void Function(String value)? onChanged;

  const TextInputField({
    super.key,
    this.hint,
    this.hintPlaceholder,
    this.floatingLabelFontSize,
    this.obscureText = false,
    this.onChanged,
    this.obscureTextToggle = false,
    this.maxLines = 1,
    this.minLines = 1,
    this.prefixWidget,
    this.keyboardType,
    this.maxLength,
    this.controller,
    this.readOnly = false,
    this.errorText,
    this.enabledBorderColor,
    this.focusedBorderColor,
    this.fillColor = AppColors.transparent,
    this.borderRadius,
    this.contentPadding,
    this.onTap,
    this.prefixIcon,
    this.suffixIcon,
    this.overheadLabel,
    this.shadowColor,
    this.hintTextColor,
    this.textColor,
  });

  @override
  TextInputFieldState createState() => TextInputFieldState();
}

class TextInputFieldState extends State<TextInputField> {
  bool textObscured = false;
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    textObscured = widget.obscureText;
    controller = widget.controller ?? TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // decoration: BoxDecoration(
        // boxShadow: [
        //   BoxShadow(
        //     color: widget.shadowColor ??
        //         AppColors.lightGrey.withOpacity(0.4),
        //     offset: const Offset(15, 15),
        //     blurRadius: 30,
        //   ),
        // ],
      // ),
      child: TextFormField(
        controller: controller,
        minLines: widget.minLines,
        maxLines: widget.maxLines,
        obscureText: widget.obscureText && textObscured,
        readOnly: widget.readOnly,
        cursorColor: AppColors.accent2,
        style: TextStyle(color: widget.textColor ?? AppColors.white),
        decoration: InputDecoration(
          contentPadding: widget.contentPadding ??
              const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
          border: OutlineInputBorder(
            borderRadius: widget.borderRadius ??
                const BorderRadius.all(Radius.circular(16)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: widget.borderRadius ??
                const BorderRadius.all(
                  Radius.circular(16),
                ),
            borderSide: BorderSide(
              color: widget.enabledBorderColor ?? AppColors.lightGrey,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: widget.borderRadius ??
                const BorderRadius.all(
                  Radius.circular(16),
                ),
            borderSide: BorderSide(
              color: widget.focusedBorderColor ?? AppColors.accent2,
              width: 1,
            ),
          ),
          filled: widget.fillColor != null,
          fillColor: widget.fillColor,
          focusColor: widget.fillColor,
          hintText: widget.hintPlaceholder,
          hintStyle: TextStyle(
            color: widget.hintTextColor ?? AppColors.white,
            fontWeight: FontWeight.normal,
          ),
          labelText: widget.hint,
          labelStyle: TextStyle(
            color: widget.hintTextColor ?? AppColors.white,
            fontWeight: FontWeight.normal,
          ),
          floatingLabelStyle: TextStyle(
            color: AppColors.accent2,
            fontWeight: FontWeight.normal,
            fontSize: widget.floatingLabelFontSize ?? 16,
          ),
          suffixIcon: widget.suffixIcon ??
              (widget.obscureTextToggle ? _obscureTextToggle() : null),
          prefixIcon: widget.prefixIcon,
          prefix: widget.prefixWidget,
          errorText: widget.errorText,
        ),
        keyboardType: widget.keyboardType,
        onChanged: (value) {
          if (widget.onChanged != null) {
            widget.onChanged!(value);
          }
        },
        maxLength: widget.maxLength,
        onTap: () {
          if (widget.onTap != null) {
            widget.onTap!();
          }
        },
      ),
    );
  }

  Widget _obscureTextToggle() {
    return InkWell(
      borderRadius: BorderRadius.circular(160),
      onTap: () {
        textObscured = !textObscured;
        setState(() {});
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Icon(
          textObscured ? Icons.visibility_off : Icons.visibility,
          color: textObscured ? AppColors.grey : AppColors.accent2,
        ),
      ),
    );
  }
}