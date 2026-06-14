import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/core.dart';
import '../controller/home_controller.dart';
import '../widgets/action_bar_item.dart';
import '../widgets/circular_percentage_indicator.dart';
import '../widgets/daily_task_status_card.dart';
import '../widgets/linear_progress_bar.dart';
import '../widgets/project_card_item.dart';
import '../widgets/task_summary_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: context.appColors.background,
      appBar: AppBar(
        backgroundColor: context.appColors.background,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: "Hello !",
              fontSize: getSp(AppDimensions.size10),
              color: context.appColors.primary,
              fontWeight: FontWeight.w400,
            ),
            CustomText(
              text: "Livia Vaccaro",
              fontSize: getSp(AppDimensions.size14),
              color: context.appColors.primary,
              fontWeight: FontWeight.w900,
            ),
          ],
        ),
        centerTitle: false,
        leadingWidth: 80,
        actions: [
          const ActionBarItem(),
          SizedBox(width: getHeight(AppDimensions.size10)),
        ],
        leading: Padding(
          padding: EdgeInsets.only(left: getWidth(AppDimensions.size20)),
          child: Container(
            height: getHeight(AppDimensions.size35),
            width: getWidth(AppDimensions.size35),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.errorDark,
              image: DecorationImage(
                image: NetworkImage(
                  "https://img.magnific.com/free-photo/outdoor-shot-young-caucasian-man-with-beard-relaxing-open-air-surrounded-by-beautiful-mountain-setting-rainforest_273609-1855.jpg?semt=ais_hybrid&w=740&q=80",
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(
          left: getWidth(AppDimensions.size20),
          right: getWidth(AppDimensions.size20),
          top: getHeight(AppDimensions.size20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DailyTaskStatusCard(percentage: 80),
            AppDimensions.size20.h.verticalSpace,
            Row(
              children: [
                CustomText(
                  text: "In Progress",
                  fontSize: getSp(AppDimensions.size14),
                  color: AppColors.backgroundDark,
                ),
                AppDimensions.size10.w.horizontalSpace,
                Container(
                  height: getHeight(AppDimensions.size20),
                  width: getWidth(AppDimensions.size20),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.borderLight,
                  ),
                  child: Center(
                    child: CustomText(
                      text: controller.projectData.length.toString(),
                      color: AppColors.primaryVariantLight,
                      fontSize: getSp(AppDimensions.size10),
                    ),
                  ),
                ),
              ],
            ),
            AppDimensions.size10.h.verticalSpace,

            SizedBox(
              height: getHeight(AppDimensions.size130),
              child: ListView.separated(
                separatorBuilder: (context, index) {
                  return const SizedBox(width: 16);
                },
                itemCount: controller.projectData.length,
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final data = controller.projectData[index];
                  return ProjectCardItem(
                    boxColor: data.bgColor,

                    categoryText: data.category,
                    titleText: data.title,
                    child: LinearProgressBar(
                      percentage: data.progress,
                      progressColor: data.progressColor,
                    ),
                  );
                },
              ),
            ),
            AppDimensions.size10.h.verticalSpace,
            Row(
              children: [
                CustomText(
                  text: "Task Groups",
                  fontSize: getSp(AppDimensions.size14),
                  color: AppColors.backgroundDark,
                ),
                AppDimensions.size10.w.horizontalSpace,
                Container(
                  height: getHeight(AppDimensions.size20),
                  width: getWidth(AppDimensions.size20),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.borderLight,
                  ),
                  child: Center(
                    child: CustomText(
                      text: controller.taskGroupData.length.toString(),
                      color: AppColors.primaryVariantLight,
                      fontSize: getSp(AppDimensions.size10),
                    ),
                  ),
                ),
              ],
            ),

            AppDimensions.size10.h.verticalSpace,
            Expanded(
              child: ListView.separated(
                separatorBuilder: (context, index) {
                  return SizedBox(height: getHeight(AppDimensions.size10));
                },
                itemCount: controller.taskGroupData.length,
                shrinkWrap: true,

                itemBuilder: (context, index) {
                  final data = controller.taskGroupData[index];
                  return TaskSummaryTile(
                    title: data.title,
                    taskCount: data.taskCount.toString(),
                    iconPath: data.iconPath,
                    child: CircularPercentageIndicator(
                      percentage: data.progress,
                      progressColor: AppColors.primaryVariantLight,
                      fontColor: AppColors.backgroundDark,
                      size: 70,
                    ),
                  );
                },
              ),
            ),
            AppDimensions.size5.h.verticalSpace,
          ],
        ),
      ),
    );
  }
}
