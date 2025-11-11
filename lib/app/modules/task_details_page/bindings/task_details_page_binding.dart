import 'package:get/get.dart';

import '../controllers/task_details_page_controller.dart';

class TaskDetailsPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TaskDetailsPageController>(
      () => TaskDetailsPageController(),
    );
  }
}
