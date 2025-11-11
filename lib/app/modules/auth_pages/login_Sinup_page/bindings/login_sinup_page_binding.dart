import 'package:get/get.dart';

import '../controllers/login_sinup_page_controller.dart';

class LoginSinupPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginSinUpPageController>(
      () => LoginSinUpPageController(),
    );
  }
}
