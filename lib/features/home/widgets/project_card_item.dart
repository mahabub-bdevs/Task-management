import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/core.dart';
import '../../../core/utils/app_images.dart';
import '../../../core/widgets/custom_svg_icon.dart';

class ProjectCardItem extends StatelessWidget {
  final Color boxColor;
  final String categoryText;
  final String titleText;
  final Widget child;
  const ProjectCardItem({
    super.key,
    required this.boxColor,
    required this.categoryText,
    required this.titleText,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: getHeight(AppDimensions.size130),
      width: getWidth(AppDimensions.size230),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.size30)),
        color: boxColor,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: getWidth(AppDimensions.size10),
          top: getHeight(AppDimensions.size14),
          right: getWidth(AppDimensions.size14),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: categoryText,
                  fontSize: getSp(AppDimensions.size8),
                  color: AppColors.backgroundDark.withValues(alpha: 0.5),
                ),
                Container(
                  height: getHeight(AppDimensions.size26),
                  width: getWidth(AppDimensions.size26),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      getRadius(AppDimensions.size5),
                    ),
                    color: AppColors.scrimLight,
                  ),
                  child: Center(
                    child: CustomSvgIcon(
                      assetName: ImagePath.categoryImage,
                      height: getHeight(AppDimensions.size20),
                      width: getWidth(AppDimensions.size20),
                    ),
                  ),
                ),
              ],
            ),
            AppDimensions.size10.h.verticalSpace,
            CustomText(
              text: titleText,
              maxLines: 2,
              fontSize: getSp(AppDimensions.size10),
              color: AppColors.backgroundDark,
            ),
            AppDimensions.size7.h.verticalSpace,
            child,
          ],
        ),
      ),
    );
  }
}
