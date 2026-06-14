import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/core.dart';
import '../../splash/widgets/main_bottom.dart';
import 'circular_percentage_indicator.dart';

class DailyTaskStatusCard extends StatelessWidget {
  final double percentage;
  final VoidCallback? manuOnTap;
  const DailyTaskStatusCard({super.key, this.percentage = 50, this.manuOnTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: getHeight(AppDimensions.size150),
      width: getWidth(double.infinity),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.size14)),
        color: AppColors.primaryVariantLight,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: getWidth(AppDimensions.size10),
          top: getHeight(AppDimensions.size10),
          right: getWidth(AppDimensions.size20),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                CustomText(
                  text: '''Your today’s task
almost done!''',
                  color: AppColors.backgroundLight,
                  fontSize: getSp(AppDimensions.size8),
                ),
                AppDimensions.size30.h.verticalSpace,
                MainBottom(
                  text: "View Task",
                  onTap: () {},
                  boxWight: getWidth(AppDimensions.size130),
                  boxColor: AppColors.backgroundLight,
                  fontColor: AppColors.backgroundDark,
                ),
              ],
            ),

            Center(
              child: CircularPercentageIndicator(
                percentage: percentage,
                suffix: "%",
                size: getHeight(90),
                strokeWidth: 10,
                fontSize: getSp(AppDimensions.size12),
              ),
            ),

            GestureDetector(
              onTap: manuOnTap,
              child: Container(
                height: getHeight(AppDimensions.size26),
                width: getWidth(AppDimensions.size26),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    getRadius(AppDimensions.size7),
                  ),
                  color: AppColors.backgroundLight.withAlpha(100),
                ),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      3,
                      (index) => Container(
                        margin: EdgeInsetsGeometry.only(left: getWidth(1)),
                        height: getHeight(AppDimensions.size5),
                        width: getWidth(AppDimensions.size5),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.backgroundLight,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
