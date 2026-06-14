import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/utils/app_images.dart';
import '../model/project_card_model.dart';
import '../model/task_group_model.dart';

class HomeController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxBool isMoreLoading = false.obs;
  final RxString errorMsg = ''.obs;

  final RxList<ProjectCardModel> projectData = <ProjectCardModel>[].obs;
  final RxList<TaskGroupModel> taskGroupData = <TaskGroupModel>[].obs;
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    // TODO: implement onInit
    projectList();
    taskGroupList();
    super.onInit();
  }

  void projectList() {
    projectData.value = [
      const ProjectCardModel(
        id: "1",
        category: "Office Project",
        title: "Grocery shopping app design",
        progress: 80.0,
        iconPath: "",
        backgroundColor: 0xFFE7F3FF,
        progressBarColor: 0xFF0087FF,
      ),
      const ProjectCardModel(
        id: "2",
        category: "Personal Project",
        title: "Uber Eats redesign challange",
        progress: 70.0,
        iconPath: "",
        backgroundColor: 0xFFFFE9E1,
        progressBarColor: 0xFFB71C1C,
      ),
      const ProjectCardModel(
        id: "1",
        category: "Office Project",
        title: "Grocery shopping app design",
        progress: 50.0,
        iconPath: "",
        backgroundColor: 0xFFE7F3FF,
        progressBarColor: 0xFF0087FF,
      ),
      const ProjectCardModel(
        id: "2",
        category: "Personal Project",
        title: "Uber Eats redesign challange",
        progress: 70.0,
        iconPath: "",
        backgroundColor: 0xFFFFE9E1,
        progressBarColor: 0xFFB71C1C,
      ),
      const ProjectCardModel(
        id: "1",
        category: "Office Project",
        title: "Grocery shopping app design",
        progress: 50.0,
        iconPath: "",
        backgroundColor: 0xFFE7F3FF,
        progressBarColor: 0xFF0087FF,
      ),
    ];
  }

  void taskGroupList() {
    taskGroupData.value = [
      const TaskGroupModel(
        id: "1",
        title: "Office Project",
        taskCount: 23,
        progress: 50.0,
        iconPath: ImagePath.categoryImage,
        iconBackgroundColor: 0xFFE7F3FF,
        progressColor: 0xFFB71C1C,
      ),
      const TaskGroupModel(
        id: "1",
        title: "Personal Project",
        taskCount: 50,
        progress: 80.0,
        iconPath: ImagePath.userOctagon,
        iconBackgroundColor: 0xFFE7F3FF,
        progressColor: 0xFFB71C1C,
      ),
      const TaskGroupModel(
        id: "1",
        title: "Daily Study",
        taskCount: 50,
        progress: 70.0,
        iconPath: ImagePath.bookImage,
        iconBackgroundColor: 0xFFE7F3FF,
        progressColor: 0xFFB71C1C,
      ),
      const TaskGroupModel(
        id: "1",
        title: "Office Project",
        taskCount: 23,
        progress: 20.0,
        iconPath: ImagePath.categoryImage,
        iconBackgroundColor: 0xFFE7F3FF,
        progressColor: 0xFFB71C1C,
      ),
    ];
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
