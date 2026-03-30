import 'package:flutter/material.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/extensions.dart';

class PillWidget extends StatelessWidget {
  final String? label;
  final double? fontSize;
  final Color? textColor;
  final IconData? suffixIcon;
  final Color? suffixIconColor;
  final IconData? prefixIcon;
  final Color? prefixIconColor;
  final double? iconSize;
  final int? badgeCount;
  final Color? badgeColor;
  final Color? color;
  final Color? borderColor;
  final double? radius;
  final EdgeInsetsGeometry? padding;
  final double? letterSpacing;
  final FontWeight? fontWeight;
  final void Function()? onTap;
  final void Function()? onSuffixIconClick;

  const PillWidget({
    Key? key,
    this.label,
    this.fontSize,
    this.textColor,
    this.suffixIcon,
    this.suffixIconColor,
    this.prefixIcon,
    this.prefixIconColor,
    this.iconSize,
    this.badgeCount,
    this.badgeColor,
    this.color,
    this.borderColor,
    this.radius,
    this.letterSpacing,
    this.fontWeight,
    this.padding,
    this.onTap,
    this.onSuffixIconClick,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(radius ?? 8),
      onTap: onTap,
      child: Container(
        padding: padding ??
            EdgeInsets.symmetric(
              horizontal: 8,
              vertical: badgeCount != null ? 4 : 6,
            ),
        decoration: BoxDecoration(
          color: color ?? Colors.white,
          borderRadius: BorderRadius.circular(radius ?? 8),
          border: Border.all(color: borderColor ?? Colors.black),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (badgeCount != null) _badge(),
            if (badgeCount != null) const SizedBox(width: 4),
            if (prefixIcon != null)
              _icon(
                prefixIcon!,
                prefixIconColor,
                const EdgeInsets.only(right: 4),
                null,
              ),
            if (label.isValid())
              Text(
                label ?? "",
                style: TextStyle(
                  fontSize: fontSize,
                  color: textColor,
                  letterSpacing: letterSpacing,
                  fontWeight: fontWeight ?? FontWeight.normal,
                ),
              ),
            // const Spacer(),
            if (suffixIcon != null)
              _icon(
                suffixIcon!,
                suffixIconColor,
                const EdgeInsets.only(left: 4),
                onSuffixIconClick,
              ),
          ],
        ),
      ),
    );
  }

  Widget _icon(
    IconData iconData,
    Color? color,
    EdgeInsetsGeometry margin,
    void Function()? onClick,
  ) {
    return InkWell(
      onTap: onClick != null ? () => onClick() : null,
      child: Container(
        margin: margin,
        child: Icon(
          iconData,
          size: iconSize ?? 16,
          color: color ?? AppColors.grey,
        ),
      ),
    );
  }

  Widget _badge() {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: badgeColor ?? AppColors.grey,
      ),
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.all(6),
      child: Text(
        "$badgeCount",
        style: const TextStyle(color: AppColors.white, fontSize: 8),
      ),
    );
  }
}
