import 'package:flutter/material.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/core/utils/extensions.dart';

class InfoWidget extends StatelessWidget {
  final String? title;
  final String? value;
  final Color valueColor;

  const InfoWidget({
    super.key,
    this.title,
    this.value,
    this.valueColor = AppColors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isValid())
          Text(
            title!,
            style: const TextStyle(
              color: AppColors.grey,
              fontSize: 12,
            ),
          ),
        if (value.isValid())
          Text(
            value!,
            style: TextStyle(
              color: valueColor,
              fontSize: 14,
            ),
          ),
      ],
    );
  }
}
