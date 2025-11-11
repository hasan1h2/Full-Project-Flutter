import 'package:get/get.dart';

import '../controllers/account_setting_page_controller.dart';

class AccountSettingPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AccountSettingPageController>(
      () => AccountSettingPageController(),
    );
  }
}
