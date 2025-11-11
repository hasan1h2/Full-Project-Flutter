import 'package:flutter/material.dart';
import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_string/static_string.dart';
import '../../auth_pages/verify_page/controllers/verify_page_controller.dart';
import '../CoustomButton/coustombtn.dart';
import '../From/custom_from.dart';
import '../errotext/errotext.dart';

class CustomVerifiPage extends StatelessWidget {
  const CustomVerifiPage({
    super.key,
    required this.verifibtntitle,
    required this.onTap,
    this.isVerifyPage = true,
    required this.title,
    required this.suTitle, required this.controller, this.isEmail=false,  this.isChangePass=false,
  });
  final String verifibtntitle;
  final String title;
  final String suTitle;
  final VoidCallback onTap;
  final bool isVerifyPage;
  final bool isEmail;
  final bool isChangePass;
  // final VerifyPageController? mainController;
  final VerifyPageController controller;


  @override
  Widget build(BuildContext context) {
    // final controller = Get.find<LoginSinUpPageController>();
    return Form(
      key:controller.formKey ,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          isChangePass? CustomFrom(
      controller: controller.changePassC,
        horizontalpd: 10,
        isPassword: false,
        loginHent: StaticString.passWordhent,
        loginTitle: StaticString.tPassword,
        verticalpd: 5,
        mainController: controller,
        validator:(value) => controller.validator(value,true) ,


      ): Text(
            title,

            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w500,
              color: Color(StaticColors.primaryTextColor),
            ),
          ),
          isChangePass ?SizedBox(height: 0):SizedBox(height: 10),
          isChangePass?SizedBox(height: 0):  Text(
            suTitle,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Color(StaticColors.secondaryTextColor),
            ),
          ),
          isChangePass?ErroText.erroWarning(controller.changePassError):SizedBox(width: 0,),
          isChangePass? SizedBox(height: 10):SizedBox(height: 30),
          isVerifyPage
              ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomFrom(
                      controller: controller.emailC,
                      horizontalpd: 10,
                      isPassword: false,
                      loginHent: StaticString.emailHent,
                      loginTitle: StaticString.emailTitle,
                      verticalpd: 5,
                      mainController: controller,
                              validator:(value) => controller.validator(value,true) ,


                    ),
                  ErroText.erroWarning(controller.emailError),
                ],
              )

              : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFrom(
                      controller: controller.passC,
                      horizontalpd: 10,
                      isPassword: true,
                      loginHent: StaticString.passWordhent,
                      loginTitle: StaticString.newPasswordTitle,
                      verticalpd: 5,
                      mainController: controller,
                      validator: (value) =>
                          controller.validator(value,false),
                    ),
                    ErroText.erroWarning(controller.passError),
                    isChangePass? SizedBox(height: 15):SizedBox(height: 25),
                    CustomFrom(
                      controller: controller.conPassC,
                      horizontalpd: 10,
                      isPassword: true,
                      loginHent: StaticString.passWordhent,
                      loginTitle: StaticString.confirmpassword,
                      verticalpd: 5,
                      mainController: controller,
                      validator: (value) =>
                          controller.validator(value,false,isConfirm: true),
                    ),
                    ErroText.erroWarning(controller.confPassError)
                  ],
                ),

          isChangePass? SizedBox(height: 25):SizedBox(height: 80),
          CoustomBtn(btnTitle: verifibtntitle, onTap: onTap, arro: false),
        ],
      ),
    );
  }
}
