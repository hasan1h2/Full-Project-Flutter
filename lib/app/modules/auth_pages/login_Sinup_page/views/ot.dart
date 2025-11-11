// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../../../data/utils/static_string/static_string.dart';
// import '../../../../routes/app_pages.dart';
// import '../../../global_widget/snackbar/snackbar.dart';
//
// class LoginSinUpPageController extends GetxController {
//   final formKey = GlobalKey<FormState>();
//   var isObscure = true.obs;
//   RxBool remember = false.obs;
//   var emailError = "".obs;
//   var fNameError = "".obs;
//   var adressError = "".obs;
//   var passError = "".obs;
//   var confPassError = "".obs;
//   TextEditingController emailC = TextEditingController();
//   TextEditingController passC = TextEditingController();
//   TextEditingController conPass = TextEditingController();
//   void togglePassword() {
//     isObscure.value = !isObscure.value;
//   }
//
//   bool login() {
//     if (remember.value == false) {
//       MySnackbar.showWarning(
//           'Warning',
//           "Please check 'Remember me' to continue",
//           0xffFFFFFF,
//           0xffF54927
//       );
//       return false;
//     } else {
//       if (formKey.currentState!.validate()) {
//         print("Login Successful");
//         return true;
//       } else {
//         print("Validation Failed");
//         return false;
//       }
//     }
//   }
//
//
//   // String? validatorNameAddre(String? value,bool isPass,erroTitle) {
//   //   if (value == null || value.isEmpty  ) {
//   //     isPass? confPassError.value = "Confirm password cannot be empty": fNameError.value = "$erroTitle cannot be empty";
//   //     return '';
//   //   }
//   //   isPass?confPassError.value = "":passError.value="";
//   //   return null;
//   // }
//
//
//
// // Email And Password
//   String? validator(String? value,bool isemail,) {
//     if (value == null || value.isEmpty  ) {
//       isemail? emailError.value = "Email cannot be empty": passError.value = "Password cannot be empty";
//       return '';
//     }
//     final regex = isemail ? StaticString.emailRegex : StaticString.passRegex;
//     if (isemail?!regex.hasMatch(value):!regex.hasMatch(value)) {
//       isemail? emailError.value = "Enter a valid email address":passError.value = "Password must contain A-Z, a-z, 0-9 & min 6 chars";
//       return '';
//     }
//
//     isemail?emailError.value = "":passError.value="";
//     return null;
//   }
//
//
//
//   String? validatePassword(String? value) {
//     if (value == null || value.isEmpty) {
//       passError.value = "Password can't be empty";
//       return passError.value;
//     }
//     passError.value = '';
//     return null;
//   }
//
//   String? validateConfirmPassword(String? value) {
//     if (value == null || value.isEmpty) {
//       confPassError.value = "Confirm Password can't be empty";
//       return confPassError.value;
//     } else if (value != passC.value) {
//       confPassError.value = "Password does not match";
//       return confPassError.value;
//     }
//     confPassError.value = '';
//     return null;
//   }
//
//
//
//
//
//
//   @override
//   void onClose() {
//     emailC.dispose();
//     passC.dispose();
//     super.onClose();
//   }
//
//
// }