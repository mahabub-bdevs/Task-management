import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/core.dart';
import '../../../core/utils/app_icons.dart';
import '../../../core/widgets/custom_svg_icon.dart';

class GroupFilterCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String subTitle;
  final bool? isLeading;
  final VoidCallback? onTap;
  const GroupFilterCard({
    super.key,
    required this.iconPath,
    required this.title,
    required this.subTitle,
    this.isLeading = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: getHeight(AppDimensions.size75),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.size22)),
        color: AppColors.elevatedSurfaceLight,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: getWidth(AppDimensions.size18),
          top: getHeight(AppDimensions.size10),
          bottom: getHeight(AppDimensions.size10),
          right: getWidth(AppDimensions.size18),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              child: Row(
                children: [
                  Container(
                    height: getHeight(AppDimensions.size26),
                    width: getWidth(AppDimensions.size26),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        getRadius(AppDimensions.size5),
                      ),
                      color: isLeading == true
                          ? AppColors.errorDark.withValues(alpha: 0.1)
                          : Colors.transparent,
                    ),
                    child: Center(
                      child: CustomSvgIcon(
                        assetName: iconPath,
                        height: getHeight(AppDimensions.size22),
                        width: getWidth(AppDimensions.size22),
                      ),
                    ),
                  ),
                  AppDimensions.size15.w.horizontalSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: title,
                        fontSize: getSp(AppDimensions.size10),
                        color: AppColors.borderLight,
                        fontWeight: FontWeight.w400,
                      ),
                      CustomText(
                        text: subTitle,
                        fontSize: getSp(AppDimensions.size12),
                        color: AppColors.backgroundDark,
                        fontWeight: FontWeight.w800,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: onTap,
              behavior: HitTestBehavior.opaque,
              child: CustomSvgIcon(
                assetName: IconPath.arrowDown,
                height: getHeight(AppDimensions.size20),
                width: getWidth(AppDimensions.size20),
                color: AppColors.backgroundDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
