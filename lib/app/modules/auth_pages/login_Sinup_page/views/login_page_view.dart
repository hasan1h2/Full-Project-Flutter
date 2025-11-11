import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/utils/static_colors/static_colors.dart';
import '../../../../data/utils/static_string/static_string.dart';
import '../../../../data/utils/static_style/staticstyle.dart';
import '../../../../routes/app_pages.dart';
import '../../../global_widget/CoustomButton/coustombtn.dart';
import '../../../global_widget/CustomHading/custom_title.dart';
import '../../../global_widget/CustomPolicy/custom_policy.dart';
import '../../../global_widget/Divider/dvider.dart';
import '../../../global_widget/From/custom_from.dart';
import '../../../global_widget/bottomloginsinuptotle/buttom_title.dart';
import '../../../global_widget/errotext/errotext.dart';
import '../controllers/login_sinup_page_controller.dart';

class LoginPageView extends StatelessWidget {
  LoginPageView({super.key});
  final mainController = Get.find<LoginSinUpPageController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Form(
          key: mainController.formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomHading(
                title: StaticString.loginTitle,
                subtitle: StaticString.loginSubTitle,
              ),
              SizedBox(height: 25),

              CustomFrom(
                loginTitle: StaticString.emailTitle,
                loginHent: StaticString.emailHent,
                isPassword: false,
                controller: mainController.emailC,
                horizontalpd: 15,
                verticalpd: 5,
                  validator: (value) => mainController.validator(value,true,false), mainController: mainController,
              ),
              ErroText.erroWarning(mainController.emailError),

              SizedBox(height: 15),

              CustomFrom(
                loginTitle: StaticString.passWordTitle,
                loginHent: StaticString.passWordhent,
                isPassword: true,
                controller: mainController.passC,
                horizontalpd: 15,
                verticalpd: 5,
                validator: (value) => mainController.validator(value,false,false), mainController: mainController,
              ),
              ErroText.erroWarning(mainController.passError),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomPolicy(
                    controller: mainController.remember,
                    title: StaticString.rememberTitle,
                    fontSiz: 12,
                  ),
                  TextButton(
                    onPressed: () => Get.toNamed(Routes.PASS_RES_PAGE),
                    child: Text(StaticString.forgetPass),
                  ),
                ],
              ),

              SizedBox(height: 15),
              Dvider(diverTitle: StaticString.orTitle),
              SizedBox(height: 25),

              ButtomTitle(
                title1: StaticString.accountTitle,
                title2: StaticString.signUpTitle,
                onTap: () => Get.toNamed(Routes.SINUP_PAGE),
              ),

              SizedBox(height: 25),

              CoustomBtn(
                onTap: () {
                  bool login= mainController.login();
                  login?Get.toNamed(Routes.HOME):null;
                },
                btnTitle: StaticString.logInTitle,
                arro: false,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// LoginPageView
