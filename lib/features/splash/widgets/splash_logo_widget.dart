import 'package:flutter/material.dart';
import '../../../core/core.dart';
import '../../../core/utils/app_images.dart';

/// The animated logo container shown on the splash screen.
class SplashLogoWidget extends StatelessWidget {
  const SplashLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: getHeight(500),
      width: getWidth(double.infinity),
      decoration: const BoxDecoration(
        image: DecorationImage(image: AssetImage(ImagePath.splashImage)),
      ),
    );
  }
}
