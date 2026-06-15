import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/core.dart';
import '../../../core/utils/app_icons.dart';
import '../../../core/widgets/custom_svg_icon.dart';
import '../../home/widgets/action_bar_item.dart';
import '../controller/task_controller.dart';
import '../widget/date_category_item.dart';
import '../widget/date_time_line_picker.dart';
import '../widget/schedule_task_tile.dart';

class ToDayTaskScreen extends StatelessWidget {
  const ToDayTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TaskController>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.backgroundLight,
        leading: Padding(
          padding: EdgeInsets.only(left: getWidth(AppDimensions.size12)),
          child: const CustomSvgIcon(assetName: IconPath.arrowLeft),
        ),
        title: CustomText(
          text: "Today’s Tasks",
          fontSize: getSp(AppDimensions.size10),
          color: AppColors.backgroundDark,
          fontWeight: FontWeight.w800,
        ),
        actions: [
          const ActionBarItem(),
          SizedBox(width: getWidth(AppDimensions.size14)),
        ],
      ),
      body: Column(
        children: [
          AppDimensions.size20.h.verticalSpace,
          Obx(() {
            return Padding(
              padding: EdgeInsets.only(left: getWidth(AppDimensions.size10)),
              child: SizedBox(
                height: getHeight(AppDimensions.size90),
                child: ListView.separated(
                  separatorBuilder: (context, index) {
                    return SizedBox(width: getWidth(AppDimensions.size10));
                  },
                  itemCount: controller.dateTimeData.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    final data = controller.dateTimeData[index];
                    return DateTimeLinePicker(
                      onTap: () {
                        controller.selectDate(index);
                      },
                      isExpand: data.isSelected,
                      month: data.month,
                      date: data.date,
                      day: data.day,
                    );
                  },
                ),
              ),
            );
          }),
          AppDimensions.size10.h.verticalSpace,
          Padding(
            padding: EdgeInsets.only(left: getWidth(AppDimensions.size10)),
            child: SizedBox(
              height: getHeight(AppDimensions.size35),

              child: ListView.separated(
                separatorBuilder: (context, index) {
                  return SizedBox(width: getWidth(AppDimensions.size10));
                },
                itemCount: controller.dateCategory.length,
                scrollDirection: Axis.horizontal,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  final data = controller.dateCategory[index];

                  return Obx(() {
                    final isSelected =
                        controller.categorySelectedIndex.value == index;

                    return DateCategoryItem(
                      onTap: () {
                        controller.categorySelectedIndex.value = index;
                      },
                      isExpand: isSelected,
                      title: data.toString(),
                    );
                  });
                },
              ),
            ),
          ),
          AppDimensions.size10.h.verticalSpace,
          Expanded(
            child: ListView.separated(
              separatorBuilder: (context, index) {
                return SizedBox(height: getHeight(AppDimensions.size10));
              },
              itemCount: controller.scheduleTaskData.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final data = controller.scheduleTaskData[index];
                return ScheduleTaskTile(
                  projectTitle: data.projectTitle,
                  taskName: data.taskName,
                  time: data.time,
                  status: data.status,
                  iconPath: data.iconPath,
                  statusBgColor: data.statusBackgroundColor,
                  statusColor: data.statusColor,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
