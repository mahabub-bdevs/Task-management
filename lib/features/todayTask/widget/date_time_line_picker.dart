import 'package:flutter/material.dart';

import '../../../core/core.dart';

class DateTimeLinePicker extends StatelessWidget {
  final String month;
  final String date;
  final String day;
  final VoidCallback? onTap;
  final bool? isExpand;
  const DateTimeLinePicker({
    super.key,
    required this.month,
    required this.date,
    required this.day,
    this.onTap,
    this.isExpand,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: getHeight(90),
        width: getWidth(70),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(getRadius(AppDimensions.size14)),
          color: isExpand == true
              ? AppColors.primaryVariantLight
              : AppColors.elevatedSurfaceLight,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            CustomText(
              text: month,
              fontSize: getSp(AppDimensions.size10),
              color: isExpand == true
                  ? AppColors.backgroundLight
                  : AppColors.backgroundDark,
              fontWeight: FontWeight.w600,
            ),
            CustomText(
              text: date,
              fontSize: getSp(AppDimensions.size14),
              color: isExpand == true
                  ? AppColors.backgroundLight
                  : AppColors.backgroundDark,
              fontWeight: FontWeight.bold,
            ),
            CustomText(
              text: day,
              fontSize: getSp(AppDimensions.size10),
              color: isExpand == true
                  ? AppColors.backgroundLight
                  : AppColors.backgroundDark,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}
