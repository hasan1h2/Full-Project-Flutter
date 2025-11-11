import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfilePageController extends GetxController {
  RxBool showMore = false.obs;

  RxString  fNameError = ''.obs;
  RxString  emailError = ''.obs;
  RxString  adressError = ''.obs;
  RxString  passError = ''.obs;
  RxString  confPassError = ''.obs;
  // TextEditingControllers
  TextEditingController fNameC = TextEditingController();
  TextEditingController lNameC = TextEditingController();
  TextEditingController emailC = TextEditingController();
  TextEditingController adressC = TextEditingController();
  TextEditingController passC = TextEditingController();
  TextEditingController conPassC = TextEditingController();

  void toggleMore() {
    showMore.value = !showMore.value;
  }
}
