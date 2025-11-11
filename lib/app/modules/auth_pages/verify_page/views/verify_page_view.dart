import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/utils/static_string/static_string.dart';
import '../../../../routes/app_pages.dart';
import '../../../global_widget/customVerifyPage/customverifypage.dart';
import '../controllers/verify_page_controller.dart';
class VerifyPageView extends StatelessWidget {
   VerifyPageView({super.key});
  final mainController = Get.find<VerifyPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: CustomVerifiPage(
          verifibtntitle: StaticString.verifyPageBtnTitle,
          onTap: () {
            bool  login= mainController.login();
            login? Get.toNamed(Routes.OTP_PAGE):null;
          },
          title: StaticString.verifyPageTitle,
          suTitle: StaticString.verifyPageSubTitle,
          controller: mainController,
        ),
      ),
    );
  }
}

