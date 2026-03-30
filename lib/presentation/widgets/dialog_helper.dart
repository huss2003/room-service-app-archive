import 'package:flutter/material.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/extensions.dart';
import 'package:room_service_app/presentation/widgets/button.dart';

enum DialogDismissIndicator { arrow, handle }

class ActionButton {
  final String label;
  final void Function() onTap;

  ActionButton(this.label, this.onTap);
}

class DialogHelper {
  static Widget createSimpleAlertDialog({
    String? title,
    String? message,
    String? description,
    ActionButton? positiveAction,
    ActionButton? negativeAction,
  }) {
    return Dialog(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      backgroundColor: AppColors.white,
      surfaceTintColor: AppColors.white,
      child: Container(
        // color: Colors.red,
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (title.isValid())
              Text(
                title!,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
                textAlign: TextAlign.center,
              ),
            if (message.isValid()) const SizedBox(height: 8),
            if (message.isValid())
              Text(
                message!,
                style: const TextStyle(color: Colors.black),
                textAlign: TextAlign.center,
              ),
            if (description.isValid()) const SizedBox(height: 16),
            if (description.isValid())
              Text(
                description!,
                style: const TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            if (positiveAction != null || negativeAction != null)
              const SizedBox(height: 48),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (negativeAction != null)
                  Button(
                    color: AppColors.transparent,
                    borderColor: AppColors.grey,
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
                    label: negativeAction.label,
                    fontSize: 14,
                    textColor: AppColors.grey,
                    radius: const BorderRadius.all(Radius.circular(12)),
                    shadow: const BoxShadow(color: AppColors.transparent),
                    onClick: () => negativeAction.onTap(),
                  ),
                if (negativeAction == null)
                  const Spacer(),
                if (positiveAction != null)
                  Button(
                    color: AppColors.primary,
                    borderColor: AppColors.primary,
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
                    label: positiveAction.label,
                    fontSize: 14,
                    radius: const BorderRadius.all(Radius.circular(12)),
                    shadow: const BoxShadow(color: AppColors.transparent),
                    textColor: AppColors.white,
                    onClick: () => positiveAction.onTap(),
                  ),
              ],
            ),
            // if (positiveAction != null)
            //   Button(
            //     margin: const EdgeInsets.symmetric(horizontal: 52),
            //     color: AppColors.primary,
            //     borderColor: AppColors.primary,
            //     padding: const EdgeInsets.symmetric(vertical: 8),
            //     label: positiveAction.label,
            //     fontSize: 18,
            //     textColor: AppColors.white,
            //     onClick: () => positiveAction.onTap(),
            //   ),
            // if (negativeAction != null) const SizedBox(height: 24),
            // if (negativeAction != null)
            //   Button(
            //     margin: const EdgeInsets.symmetric(horizontal: 52),
            //     color: AppColors.transparent,
            //     borderColor: AppColors.primary,
            //     padding: const EdgeInsets.symmetric(vertical: 8),
            //     label: negativeAction.label,
            //     fontSize: 18,
            //     textColor: AppColors.primary,
            //     onClick: () => negativeAction.onTap(),
            //   ),
          ],
        ),
      ),
    );
  }

  static Widget createAlertDialog({String? title, String? message}) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      content: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 24),
            if (title.isValid())
              Text(
                title!,
                style: const TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            const SizedBox(height: 16),
            if (message.isValid()) Text(message!),
          ],
        ),
      ),
    );
  }

  static Widget createBottomSheetWidget(
    DialogDismissIndicator? indicator,
    String? title,
    Widget? child,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (indicator == DialogDismissIndicator.handle)
          Container(
            height: 4,
            width: 72,
            margin: const EdgeInsets.all(16),
            decoration: ShapeDecoration(
              shape: const StadiumBorder(),
              color: Colors.grey.withOpacity(0.5),
            ),
          ),
        if (indicator == DialogDismissIndicator.arrow)
          Container(
            margin: const EdgeInsets.all(8),
            child: const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Colors.grey,
              size: 28,
            ),
          ),
        if (indicator == null) const SizedBox(height: 8),
        if (title.isValid())
          Container(
            padding: const EdgeInsets.all(16),
            child: Text(
              title!,
              style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  letterSpacing: 1,
                  fontWeight: FontWeight.bold),
            ),
          ),
        Flexible(child: child ?? Container()),
      ],
    );
  }
}
