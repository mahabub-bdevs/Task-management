import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/core.dart';
import '../../../core/utils/app_icons.dart';
import '../../../core/utils/app_images.dart';
import '../../../core/widgets/custom_svg_icon.dart';
import '../../home/widgets/action_bar_item.dart';
import '../../splash/widgets/main_bottom.dart';
import '../controller/add_product_controller.dart';
import '../widget/group_filter_card.dart';
import '../widget/logo_picker_tile.dart';
import '../widget/project_input_tile.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AddProductController>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        leadingWidth: 50,
        centerTitle: true,
        title: CustomText(
          text: "Add Project",
          fontSize: getSp(AppDimensions.size12),
          color: AppColors.backgroundDark,
        ),
        leading: Padding(
          padding: EdgeInsets.only(left: getWidth(AppDimensions.size10)),
          child: GestureDetector(
            onTap: (){
              Get.back();
            },
            child: CustomSvgIcon(
              assetName: IconPath.arrowLeft,
              height: getHeight(AppDimensions.size24),
              width: getWidth(AppDimensions.size24),
            ),
          ),
        ),
        actions: [
          const ActionBarItem(),
          SizedBox(width: getWidth(AppDimensions.size10)),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            left: getWidth(AppDimensions.size15),
            right: getWidth(AppDimensions.size15),
            top: getHeight(AppDimensions.size20),
          ),
          child: Column(
            children: [
              Obx(() {
                return GroupFilterCard(
                  onTap: null,
                  iconPath: ImagePath.categoryImage,
                  title: 'Task Group',
                  subTitle: controller.selectedTaskGroup.value,
                  isLeading: true,
                );
              }),
              AppDimensions.size14.h.verticalSpace,
              const ProjectInputTile(
                title: "Project Name",
                hintText: "Enter Project Name",
              ),
              AppDimensions.size14.h.verticalSpace,
              const ProjectInputTile(
                title: "Description",
                hintText: "Enter Description ",
                minLines: 5,
                maxLines: 5,
              ),
              AppDimensions.size14.h.verticalSpace,
              const GroupFilterCard(
                iconPath: ImagePath.calenderImage,
                title: "Start Date",
                subTitle: "01 May, 2022",
              ),
              AppDimensions.size14.h.verticalSpace,
              const GroupFilterCard(
                iconPath: ImagePath.calenderImage,
                title: "End Date",
                subTitle: "30 Jun, 2022",
              ),
              AppDimensions.size14.h.verticalSpace,
              Obx(() {
                return LogoPickerTile(
                  onTap: () {
                    controller.pickImageFromGallery();
                  },
                  networkImage:
                      "https://static.vecteezy.com/system/resources/thumbnails/024/553/534/small/lion-head-logo-mascot-wildlife-animal-illustration-generative-ai-png.png",
                  pickedImage: controller.selectedImage.value,
                );
              }),
              SizedBox(height: getHeight(AppDimensions.size20)),
              MainBottom(
                text: "Add Product ",
                onTap: () {},
                boxHeight: getHeight(AppDimensions.size50),
              ),
              SizedBox(height: getHeight(AppDimensions.size35)),
            ],
          ),
        ),
      ),
    );
  }
}
