import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_string/static_string.dart';
import '../../../routes/app_pages.dart';
import '../../auth_pages/verify_page/controllers/verify_page_controller.dart';
import '../../global_widget/customVerifyPage/customverifypage.dart';
import '../../global_widget/customtaskappbar/customtaskappbar.dart';
import '../controllers/change_password_page_controller.dart';

class ChangePasswordPageView extends GetView<ChangePasswordPageController> {
  ChangePasswordPageView({super.key});
  final mainController = Get.find<VerifyPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomTaskAppbar(
        taskTitle: StaticString.cPassword,
        onTap: () => Get.back(),
        color: StaticColors.bgblack,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CustomVerifiPage(
              verifibtntitle: StaticString.update,
              onTap: () =>Get.back(),
              title: StaticString.newPasswordPagehading,
              suTitle: StaticString.newPasswordPageSubhading,
              isVerifyPage: false,
              controller: mainController,
              isChangePass: true,
            ),
          ],
        ),
      ),
    );
  }
}
