import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/core.dart';
import '../../../core/utils/app_images.dart';
import '../../../routes/app_routes.dart';
import 'main_bottom.dart';

/// The loading indicator shown at the bottom of the splash screen.
class SplashLoaderWidget extends StatelessWidget {
  const SplashLoaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0),
      child: MainBottom(
        text: "Let’s Start",
        onTap: () {
          Get.toNamed(AppRoutes.main);
        },
        icon: Image.asset(ImagePath.arrowLeft, height: getHeight(20)),
      ),
    );
  }
}
