import 'package:flutter/material.dart';
import '../../../core/core.dart';

class ProjectInputTile extends StatelessWidget {
  final String title;
  final String hintText;
  final int minLines;
  final int maxLines;
  final TextEditingController? controller;
  const ProjectInputTile({
    super.key,
    required this.title,
    required this.hintText,
    this.controller,
    this.minLines = 1,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsetsGeometry.only(
        top: getHeight(AppDimensions.size12),
        bottom: getHeight(AppDimensions.size12),
        left: getWidth(AppDimensions.size14),
        right: getWidth(AppDimensions.size14),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.size18)),
        color: AppColors.elevatedSurfaceLight,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: getWidth(AppDimensions.size10)),
            child: CustomText(
              text: title,
              fontSize: getSp(AppDimensions.size10),
              color: AppColors.backgroundDark.withValues(alpha: 0.5),
            ),
          ),
          TextFormField(
            style: TextStyle(
              fontSize: getSp(AppDimensions.size14),
              color: AppColors.backgroundDark,
              fontWeight: FontWeight.w900,
            ),
            controller: controller,
            maxLines: maxLines,
            minLines: minLines,
            decoration: InputDecoration(
              hintStyle: TextStyle(
                fontSize: getSp(AppDimensions.size14),
                color: AppColors.primaryVariantLight.withValues(alpha: 0.4),
                fontWeight: FontWeight.w400,
              ),
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              fillColor: Colors.transparent,
              focusColor: Colors.transparent,
              hoverColor: Colors.transparent,
              hintText: hintText,
            ),
          ),
        ],
      ),
    );
  }
}
