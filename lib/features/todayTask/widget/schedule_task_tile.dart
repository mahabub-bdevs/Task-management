import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/core.dart';
import '../../../core/widgets/custom_svg_icon.dart';

class ScheduleTaskTile extends StatelessWidget {
  final String projectTitle;
  final String taskName;
  final String time;
  final String status;
  final String iconPath;
  final Color statusColor;
  final Color statusBgColor;
  const ScheduleTaskTile({
    super.key,
    required this.projectTitle,
    required this.taskName,
    required this.time,
    required this.status,
    required this.iconPath,
    this.statusColor = AppColors.backgroundDark,
    this.statusBgColor = AppColors.borderLight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: getHeight(AppDimensions.size110),
      width: getWidth(double.infinity),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.size15)),
        color: AppColors.elevatedSurfaceLight,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: getWidth(AppDimensions.size18),
          top: getHeight(AppDimensions.size12),
          right: getWidth(AppDimensions.size18),
          bottom: getHeight(AppDimensions.size12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: projectTitle,
                  fontSize: getSp(AppDimensions.size10),
                  color: AppColors.backgroundDark.withValues(alpha: 0.5),
                  fontWeight: FontWeight.w800,
                ),
                CustomText(
                  text: taskName,
                  fontSize: getSp(AppDimensions.size11),
                  color: AppColors.backgroundDark,
                  fontWeight: FontWeight.w400,
                ),
                Row(
                  children: [
                    Icon(
                      Icons.access_time_filled,
                      size: getSp(AppDimensions.size20),
                      color: AppColors.borderLight,
                    ),
                    AppDimensions.size5.w.horizontalSpace,
                    CustomText(
                      text: time,
                      fontSize: getSp(AppDimensions.size10),
                      color: AppColors.borderLight,
                    ),
                  ],
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  height: getHeight(AppDimensions.size26),
                  width: getWidth(AppDimensions.size26),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      getRadius(AppDimensions.size10),
                    ),
                    color: AppColors.errorDark.withValues(alpha: 0.4),
                  ),
                  child: Center(child: CustomSvgIcon(assetName: iconPath)),
                ),
                Container(
                  padding: EdgeInsetsGeometry.only(
                    left: getWidth(AppDimensions.size12),
                    right: getWidth(AppDimensions.size12),
                    top: getHeight(AppDimensions.size5),
                    bottom: getHeight(AppDimensions.size5),
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      getRadius(AppDimensions.size8),
                    ),
                    color: statusBgColor.withValues(alpha: 0.1),
                  ),
                  child: Center(
                    child: CustomText(
                      text: status,
                      fontSize: getSp(AppDimensions.size10),
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
