import 'package:get/get.dart';

class PolicyTermsHelpPagesController extends GetxController {
  //TODO: Implement PolicyTermsHelpPagesController
  RxBool showMore = false.obs;
  final count = 0.obs;
  void toggleMore() {
    showMore.value = !showMore.value;
  }
}
