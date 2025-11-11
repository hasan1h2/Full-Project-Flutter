import 'package:get/get.dart';

import '../controllers/policy_terms_help_pages_controller.dart';

class PolicyTermsHelpPagesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PolicyTermsHelpPagesController>(
      () => PolicyTermsHelpPagesController(),
    );
  }
}
