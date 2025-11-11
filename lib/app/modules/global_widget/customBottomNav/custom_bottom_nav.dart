import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../ General_controller/controllers/general_controller_controller.dart';
import '../../../data/utils/static_colors/static_colors.dart';
import '../../task_details_page/controllers/task_details_page_controller.dart';
class CustomBottomNav extends StatelessWidget {

  CustomBottomNav({
    super.key,
    required this.pages,
    required this.items,
  });
  final List<dynamic> pages;
  final List<BottomNavigationBarItem> items;

  // final GeneralControllerController controller =
  // Get.put(GeneralControllerController());
  final mainController = Get.find<TaskDetailsPageController>();
  final GeneralControllerController controller = Get.find<GeneralControllerController>();



  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.currentIndex.value >= pages.length) {
        controller.currentIndex.value = 0;
      }

      return Scaffold(
        body: pages.isNotEmpty
            ? pages[controller.currentIndex.value]
            : const Center(child: Text("No Pages Found")),

        bottomNavigationBar: items.isNotEmpty
            ? BottomNavigationBar(
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          backgroundColor:Colors.white ,
          currentIndex: controller.currentIndex.value,
          showUnselectedLabels: true,
          onTap: (i) {
            if (i < pages.length) controller.changeIndex(i);
          },

          items: items,
        )
            : null,
      );
    });
  }
}
// (i) {
// if (i < pages.length) controller.changeIndex(i);
// },