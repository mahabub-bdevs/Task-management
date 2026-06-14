import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/core.dart';

/// The fd name + tagline text block on the splash screen.
class SplashTextWidget extends StatelessWidget {
  const SplashTextWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Column(
      children: [
        CustomText(
          text: '''Task Management &
To-Do List''',
          textAlign: TextAlign.center,
          fontSize: getValue<double>(
            mobile: AppDimensions.fontXXXL,
            tablet: 28,
            desktop: 36,
          ),
          fontWeight: FontWeight.bold,
          color: AppColors.backgroundDark,
        ),
        SizedBox(height: AppDimensions.spaceS.h),
        CustomText(
          text: '''This productive tool is designed to help
you better manage your task 
project-wise conveniently!''',
          fontSize: getValue<double>(
            mobile: AppDimensions.fontS,
            tablet: AppDimensions.fontM,
            desktop: AppDimensions.fontL,
          ),
          color: colors.textSecondary,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
