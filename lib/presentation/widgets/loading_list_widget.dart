import 'package:flutter/material.dart';
import 'package:room_service_app/core/utils/constants/colors.dart';
import 'package:room_service_app/presentation/widgets/spacing.dart';

class LoadingListWidget extends StatelessWidget {
  final double height;

  const LoadingListWidget({
    super.key,
    this.height = 120,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.only(
        top: 16,
        left: 16,
        right: 16,
        bottom: 72,
      ),
      itemCount: 3,
      separatorBuilder: (context, index) => const VerticalSpacing.m(),
      itemBuilder: (context, index) {
        return Container(
          height: height,
          decoration: BoxDecoration(
            color: AppColors.white.withOpacity(0.1),
            borderRadius: const BorderRadius.all(Radius.circular(16)),
          ),
        );
      },
    );
  }
}
