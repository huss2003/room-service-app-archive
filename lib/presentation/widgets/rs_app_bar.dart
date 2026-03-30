import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/extensions.dart';
import 'package:room_service_app/presentation/widgets/spacing.dart';

class AppBarAction {
  final IconData? iconData;
  final String? iconAsset;
  final String? iconLabel;
  final Function()? onTap;

  AppBarAction({
    this.iconData,
    this.iconAsset,
    this.onTap,
    this.iconLabel,
  });
}

class RsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final double? elevation;
  final AppBarAction? leadingAction;
  final List<AppBarAction>? trailingActions;

  const RsAppBar({
    Key? key,
    this.title,
    this.titleWidget,
    this.elevation,
    this.leadingAction,
    this.trailingActions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget? leadingIcon;
    if (leadingAction != null && leadingAction!.iconData != null) {
      leadingIcon = Icon(
        leadingAction!.iconData,
        color: AppColors.white,
        size: 24,
      );
    } else if (leadingAction != null && leadingAction!.iconAsset != null) {
      leadingIcon = Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leadingAction!.iconAsset!.endsWith(".svg"))
            SvgPicture.asset(
              leadingAction!.iconAsset!,
              fit: BoxFit.fill,
              width: 24,
            ),
          if (!leadingAction!.iconAsset!.endsWith(".png"))
            Image.asset(
              leadingAction!.iconAsset!,
              fit: BoxFit.fill,
              alignment: Alignment.bottomCenter,
              height: 32,
            ),
        ],
      );
    }

    return Container(
      color: AppColors.primary,
      child: Container(
        color: AppColors.black.withOpacity(0.5),
        child: SafeArea(
          child: Container(
            height: kToolbarHeight,
            padding: const EdgeInsets.only(left: 16),
            color: AppColors.white.withOpacity(0.01),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (leadingAction != null)
                  InkWell(
                    onTap: leadingAction!.onTap != null
                        ? () {
                            if (leadingAction!.onTap != null) {
                              leadingAction!.onTap!();
                            }
                          }
                        : null,
                    child: leadingIcon ?? Container(),
                  ),
                if (leadingAction != null)
                  const HorizontalSpacing.m(),
                if (titleWidget != null) titleWidget!,
                if (titleWidget == null)
                  Expanded(
                    child: Text(
                      title ?? "",
                      style: const TextStyle(
                        color: AppColors.accent2,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                if (trailingActions != null && trailingActions!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: List<Widget>.generate(
                        trailingActions!.length,
                        (index) {
                          AppBarAction trailingAction = trailingActions![index];
                          return InkWell(
                            onTap: trailingAction.onTap != null
                                ? () {
                                    if (trailingAction.onTap != null) {
                                      trailingAction.onTap!();
                                    }
                                  }
                                : null,
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: trailingAction.iconAsset.isValid()
                                  ? trailingAction.iconAsset!.endsWith(".svg")
                                      ? SvgPicture.asset(
                                          trailingAction.iconAsset!,
                                          fit: BoxFit.fill,
                                          width: 32,
                                        )
                                      : Image.asset(
                                          trailingAction.iconAsset!,
                                          fit: BoxFit.fill,
                                          alignment: Alignment.bottomCenter,
                                          height: 28,
                                        )
                                  : Icon(
                                      trailingAction.iconData,
                                      color: AppColors.white,
                                      size: 24,
                                    ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
