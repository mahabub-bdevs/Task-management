import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/core.dart';
import '../../../core/widgets/custom_svg_icon.dart';

class TaskSummaryTile extends StatelessWidget {
  final String title;
  final String taskCount;
  final String iconPath;
  final Color? iconBgColor;
  final Widget child;
  const TaskSummaryTile({
    super.key,
    required this.title,
    required this.taskCount,
    required this.iconPath,
    this.iconBgColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: getHeight(AppDimensions.size75),
      width: getWidth(double.infinity),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.size10)),
        color: AppColors.elevatedSurfaceLight,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: getWidth(AppDimensions.size10),
          right: getWidth(AppDimensions.size10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              child: Row(
                children: [
                  Container(
                    height: getHeight(AppDimensions.size35),
                    width: getWidth(AppDimensions.size35),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        getRadius(AppDimensions.size10),
                      ),
                      color: iconBgColor,
                    ),
                    child: Center(
                      child: CustomSvgIcon(
                        assetName: iconPath,
                        height: getHeight(AppDimensions.size30),
                        width: getWidth(AppDimensions.size30),
                      ),
                    ),
                  ),
                  AppDimensions.size10.w.horizontalSpace,
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: title,
                        fontSize: getSp(AppDimensions.size14),
                        color: AppColors.backgroundDark,
                        fontWeight: FontWeight.w800,
                      ),

                      CustomText(
                        text: taskCount,
                        fontSize: getSp(AppDimensions.size10),
                        color: AppColors.backgroundDark.withValues(alpha: 0.4),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }
}
