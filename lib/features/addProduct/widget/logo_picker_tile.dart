import 'dart:io';
import 'package:flutter/material.dart';

import '../../../core/core.dart';

class LogoPickerTile extends StatelessWidget {
  final String networkImage;
  final File? pickedImage;
  final VoidCallback? onTap;

  const LogoPickerTile({
    super.key,
    this.networkImage = "",
    this.pickedImage,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: getHeight(AppDimensions.size18),
        bottom: getHeight(AppDimensions.size18),
        left: getWidth(AppDimensions.size14),
        right: getWidth(AppDimensions.size14),
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.size18)),
        color: AppColors.elevatedSurfaceLight,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Container(
            height: getHeight(AppDimensions.size60),
            width: getWidth(AppDimensions.size90),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                getRadius(AppDimensions.size10),
              ),
              color: AppColors.primaryVariantLight.withValues(alpha: 0.2),

              image: pickedImage != null
                  ? DecorationImage(
                image: FileImage(pickedImage!),
                fit: BoxFit.cover,
              )
                  : networkImage.isNotEmpty
                  ? DecorationImage(
                image: NetworkImage(networkImage),
                fit: BoxFit.cover,
              )
                  : null,
            ),

            child: (pickedImage == null && networkImage.isEmpty)
                ? const Icon(Icons.image, color: Colors.grey)
                : null,
          ),


          GestureDetector(
            onTap: onTap,
            child: Container(
              height: getHeight(AppDimensions.size35),
              padding: EdgeInsets.only(
                left: getWidth(AppDimensions.size10),
                right: getWidth(AppDimensions.size10),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  getRadius(AppDimensions.size18),
                ),
                color: AppColors.borderLight,
              ),
              child: Center(
                child: CustomText(
                  text: "Change Logo",
                  fontSize: getSp(AppDimensions.size10),
                  color: AppColors.primaryVariantLight,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}