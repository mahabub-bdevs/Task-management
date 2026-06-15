import 'package:get/get.dart';

import '../../../core/core.dart';
import '../../../core/utils/app_images.dart';
import '../model/date_time_model.dart';
import '../model/schedule_task_model.dart';

class TaskController extends GetxController {
  final RxList<DateTimeModel> dateTimeData = <DateTimeModel>[].obs;
  final RxList<ScheduleTaskModel> scheduleTaskData = <ScheduleTaskModel>[].obs;
  final RxBool isLoading = false.obs;
  int selectedIndex = -1;
  var categorySelectedIndex = 0.obs;
  @override
  void onInit() {
    // TODO: implement onInit
    dateTimeList();
    scheduleTaskList();
    super.onInit();
  }

  void dateTimeList() {
    dateTimeData.value = [
      const DateTimeModel(
        id: "1",
        month: "Jan",
        date: "23",
        day: "Fri",
        isSelected: false,
      ),
      const DateTimeModel(
        id: "2",
        month: "Jan",
        date: "24",
        day: "Sat",
        isSelected: false,
      ),
      const DateTimeModel(
        id: "3",
        month: "Jan",
        date: "25",
        day: "Sun",
        isSelected: false,
      ),
      const DateTimeModel(
        id: "4",
        month: "Jan",
        date: "26",
        day: "Mon",
        isSelected: false,
      ),
      const DateTimeModel(
        id: "5",
        month: "Jan",
        date: "27",
        day: "Tue",
        isSelected: false,
      ),
      const DateTimeModel(
        id: "6",
        month: "Jan",
        date: "28",
        day: "Wed",
        isSelected: false,
      ),
      const DateTimeModel(
        id: "7",
        month: "Jan",
        date: "29",
        day: "Th",
        isSelected: false,
      ),
    ];
  }

  void scheduleTaskList() {
    scheduleTaskData.value = [
      ScheduleTaskModel(
        id: "1",
        projectTitle: "Grocery shopping app design",
        taskName: "Competitive Analysis",
        time: "12:00 PM",
        status: "Done",
        iconPath: ImagePath.categoryImage,
        statusColor: AppColors.errorDark,
        statusBackgroundColor: AppColors.errorDark.withValues(alpha: 0.4),
        iconBackgroundColor: AppColors.borderLight,
      ),
      ScheduleTaskModel(
        id: "2",
        projectTitle: "Grocery shopping app design",
        taskName: "Market Research",
        time: "10:00 PM",
        status: "In Progress",
        iconPath: ImagePath.userOctagon,
        statusColor: AppColors.secondaryLight,
        statusBackgroundColor: AppColors.secondaryLight.withValues(alpha: 0.4),
        iconBackgroundColor: AppColors.borderLight,
      ),
      ScheduleTaskModel(
        id: "3",
        projectTitle: "Uber Eats redesign challange",
        taskName: "Create Low-fidelity Wireframe",
        time: "7:00 PM",
        status: "To-do",
        iconPath: ImagePath.bookImage,
        statusColor: AppColors.infoDark,
        statusBackgroundColor: AppColors.infoDark.withValues(alpha: 0.4),
        iconBackgroundColor: AppColors.borderLight,
      ),
      ScheduleTaskModel(
        id: "4",
        projectTitle: "About design sprint",
        taskName: "How to pitch a Design Sprint",
        time: "9:00 PM",
        status: "To-do",
        iconPath: ImagePath.categoryImage,
        statusColor: AppColors.outlineDark,
        statusBackgroundColor: AppColors.outlineDark.withValues(alpha: 0.4),
        iconBackgroundColor: AppColors.borderLight,
      ),
      ScheduleTaskModel(
        id: "1",
        projectTitle: "Grocery shopping app design",
        taskName: "Competitive Analysis",
        time: "12:00 PM",
        status: "Done",
        iconPath: ImagePath.categoryImage,
        statusColor: AppColors.primaryVariantLight,
        statusBackgroundColor: AppColors.primaryVariantLight.withValues(
          alpha: 0.4,
        ),
        iconBackgroundColor: AppColors.borderLight,
      ),
    ];
  }

  List<dynamic> dateCategory = ["All", "To D0", "In Progress", "Completed"];

  void selectDate(int index) {
    if (selectedIndex != -1) {
      dateTimeData[selectedIndex] = dateTimeData[selectedIndex].copyWith(
        isSelected: false,
      );
    }

    dateTimeData[index] = dateTimeData[index].copyWith(isSelected: true);
    selectedIndex = index;

    update();
  }
}
