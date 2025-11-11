import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/utils/static_string/static_string.dart';
import '../../../global_widget/snackbar/snackbar.dart';

class VerifyPageController extends GetxController {
  final formKey = GlobalKey<FormState>();

  // Reactive variables
  var isObscure = true.obs;
  RxBool remember = false.obs;
  RxString  passError = ''.obs;
  RxString  emailError = ''.obs;
  RxString  confPassError = ''.obs;
  RxString  changePassError = ''.obs;
  // TextEditingControllers

  TextEditingController emailC = TextEditingController();
  TextEditingController passC = TextEditingController();
  TextEditingController conPassC = TextEditingController();
  TextEditingController changePassC = TextEditingController();
  // Toggle password visibility
  void togglePassword() {
    isObscure.value = !isObscure.value;
  }




  // Confirm Password Validator
  // String? validateConfirmPassword(String? value) {
  //   if (value == null || value.isEmpty) {
  //     confPassError.value = "Confirm Password can't be empty";
  //     passError.value = "New Password can't be empty";
  //     return confPassError.value;
  //   } else if (value != passC.text) {
  //     confPassError.value = "Password does not match";
  //     passError.value = "Password does not match";
  //     return confPassError.value;
  //   }
  //   StaticString.passRegex;
  //   confPassError.value = '';
  //   passError.value = '';
  //   return null;
  // }
  // String? validateVirifiEmail(String? value) {
  //   if (value == null || value.isEmpty) {
  //     emailError.value = "Email can't be empty";
  //     return emailError.value;
  //   }
  //   emailError.value = '';
  //   return null;
  // }



  // Login function
  bool login() {
    if (formKey.currentState!.validate()) {
      print("Login Successful");
      return true;
    } else {
      print("Validation Failed");
      return false;
    }
  }


  // Email And Password
  String? validator(String? value, bool isemail , {bool isConfirm = false}) {
    if (value == null || value.isEmpty) {
      isemail
          ? emailError.value = "Email cannot be empty"
          : isConfirm ?confPassError.value = "Confirm Password cannot be empty":passError.value = "Password cannot be empty";
      return '';
    }

    if (isConfirm) {
      if (value != passC.text) {
        confPassError.value = "Password does not match";
        return '';
      } else {
        confPassError.value = "";
        return null;
      }
    }

    final regex = isemail ? StaticString.emailRegex : StaticString.passRegex;
    if ( !regex.hasMatch(value)) {
      isemail
          ? emailError.value = "Enter a valid email address"
          : passError.value =
                "Password must contain A-Z, a-z, 0-9 & min 6 chars";
      return '';
    }

    isemail ? emailError.value = "" : passError.value = "";
    return null;
  }

  @override
  void onClose() {
    passC.dispose();
    conPassC.dispose();


    super.onClose();
  }
}
