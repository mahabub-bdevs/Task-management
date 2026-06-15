import 'package:get/get.dart';
import '../core/network/network_caller.dart';
import '../features/addProduct/controller/add_product_controller.dart';
import '../features/todayTask/controller/task_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // ─── Core Global Singletons ───────────────────────────────────────────────
    // These are needed throughout the entire fd lifecycle.
    Get.put<NetworkCaller>(NetworkCaller(), permanent: true);
    Get.put<TaskController>(TaskController(), permanent: true);
    Get.put<AddProductController>(AddProductController(), permanent: true);
  }
}
