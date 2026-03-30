import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/extensions.dart';

class Button extends StatelessWidget {
  final String? label;
  final IconData? iconData;
  final String? iconAsset;
  final Color? color;
  final Color? textColor;
  final double? fontSize;
  final double? iconSize;
  final double? letterSpacing;
  final Color? borderColor;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? radius;
  final BoxShadow? shadow;
  final TextDecoration? textDecoration;
  final void Function()? onClick;

  const Button({
    super.key,
    this.label,
    this.iconData,
    this.iconAsset,
    this.color = AppColors.primary,
    this.textColor = Colors.white,
    this.fontSize = 16,
    this.iconSize = 24,
    this.letterSpacing = 0,
    this.borderColor = Colors.transparent,
    this.padding,
    this.margin,
    this.radius,
    this.onClick,
    this.shadow,
    this.textDecoration,
  });

  @override
  Widget build(BuildContext context) {
    bool hasIcon = iconData != null || iconAsset != null;
    bool hasLabel = label.isValid();

    return InkWell(
      onTap: onClick,
      child: Container(
        padding: padding ??
            const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 24,
            ),
        margin: margin ?? EdgeInsets.zero,
        decoration: BoxDecoration(
          borderRadius: radius ?? BorderRadius.circular(16),
          border: Border.all(color: borderColor ?? Colors.transparent),
          color: color ?? AppColors.primary,
          boxShadow: [
            shadow ??
                BoxShadow(
                    color: AppColors.primary.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2)),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (hasIcon)
              iconData != null
                  ? Icon(
                iconData,
                size: iconSize,
                color: textColor ?? Colors.white,
              )
                  : SvgPicture.asset(
                iconAsset!,
                height: iconSize,
              ),
            if (hasIcon && hasLabel) const SizedBox(width: 4),
            if (hasLabel)
              Text(
                label!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textColor ?? Colors.white,
                  fontSize: fontSize,
                  letterSpacing: letterSpacing ?? 0,
                  decoration: textDecoration,
                  decorationColor: textColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
