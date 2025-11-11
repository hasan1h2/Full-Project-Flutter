import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_string/static_string.dart';
import '../../../data/utils/static_style/staticstyle.dart';
import '../../../routes/app_pages.dart';
import '../../global_widget/CoustomButton/coustombtn.dart';
import '../../global_widget/From/custom_from.dart';
import '../controllers/task_details_page_controller.dart';

class EditTaskView extends GetView {
   EditTaskView({super.key});
  final controller = Get.find<TaskDetailsPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        title: Text(StaticString.editTask),
        centerTitle: true,
        titleTextStyle: StaticStyle.style(16, StaticColors.bgblack, FontWeight.w500),
      ),
      body:  Padding(
        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 5),
        child: Column(
          children: [
            CustomFrom(
              loginTitle: StaticString.tasksTitle,
              loginHent: StaticString.taskHent,
              isPassword: false,
              controller: controller.taskTitle,
              horizontalpd: 15,
              verticalpd: 0,
              // validator: (value) => controller.validateNameAdre(value,true), mainController: controller,
            ),
            SizedBox(height: 20,),
            CustomFrom(
              loginTitle: StaticString.taskDescription,
              loginHent: StaticString.descriptionHent,
              isPassword: false,
              controller: controller.taskTitle,
              horizontalpd: 15,
              verticalpd: 0,isGaFrom: true,
              // validator: (value) => controller.validateNameAdre(value,true), mainController: controller,
            ),
            SizedBox(height: 20,),
            CoustomBtn(btnTitle:StaticString.updateTask , onTap:() {
              // print('object');
              // Get.toNamed(Routes.HOME);
              Get.back();
            }, arro: false,)


          ],
        ),
      )
    );
  }
}
