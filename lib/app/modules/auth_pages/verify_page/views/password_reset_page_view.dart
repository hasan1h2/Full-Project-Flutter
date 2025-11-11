import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import '../../../../data/utils/static_string/static_string.dart';
import '../../../../routes/app_pages.dart';
import '../../../global_widget/customVerifyPage/customverifypage.dart';
import '../controllers/verify_page_controller.dart';
class PsswordResetPageView extends StatelessWidget {
 PsswordResetPageView({super.key});
  final mainController = Get.find<VerifyPageController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: CustomVerifiPage(
          verifibtntitle: StaticString.continue_btntitle,
          onTap: () {

         bool  login= mainController.login();
         login? Get.toNamed(Routes.HOME):null;
          },
          title: StaticString.newPasswordPagehading,
          suTitle:StaticString.newPasswordPageSubhading ,isVerifyPage: false,
          controller: mainController,
        ),
      ),
    );
  }
}
