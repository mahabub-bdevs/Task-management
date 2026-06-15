import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/utils/app_size_class.dart';
import '../../../core/widgets/custom_text.dart';

class DateCategoryItem extends StatelessWidget {
  final String title;
  final bool? isExpand;
  final VoidCallback? onTap;

  const DateCategoryItem({
    super.key,
    required this.title,
    this.isExpand,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.only(
          top: getHeight(AppDimensions.size5),
          bottom: getHeight(AppDimensions.size5),
          left: getWidth(AppDimensions.size24),
          right: getWidth(AppDimensions.size24),
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(getRadius(AppDimensions.size8)),
          color: isExpand == true
              ? AppColors.primaryVariantLight
              : AppColors.borderLight,
        ),
        child: Center(
          child: CustomText(
            text: title,
            color: isExpand == true
                ? AppColors.backgroundLight
                : AppColors.primaryVariantLight,
            fontSize: getSp(AppDimensions.size10),
          ),
        ),
      ),
    );
  }
}
