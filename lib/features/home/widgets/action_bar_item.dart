import 'package:flutter/material.dart';

import '../../../core/core.dart';
import '../../../core/utils/app_icons.dart';
import '../../../core/widgets/custom_svg_icon.dart';

class ActionBarItem extends StatelessWidget {
  const ActionBarItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomSvgIcon(
          assetName: IconPath.notification,
          height: getHeight(AppDimensions.size26),
          width: getHeight(AppDimensions.size26),
        ),
        Positioned(
          top: 0,
          right: 7,
          child: Container(
            height: getHeight(AppDimensions.size7),
            width: getWidth(AppDimensions.size7),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryVariantLight,
            ),
          ),
        ),
      ],
    );
  }
}
