import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/utils/static_string/static_string.dart';

class TaskDetailsPageController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Reactive variables

  // RxString  confPassError = ''.obs;
  // TextEditingControllers

  TextEditingController taskTitle = TextEditingController();
  TextEditingController taskDesc = TextEditingController();


  @override
  void onClose() {
    taskTitle.dispose();
    taskDesc.dispose();


    super.onClose();
  }
}
