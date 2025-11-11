import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/utils/static_string/static_string.dart';
import '../../../../routes/app_pages.dart';
import '../../../global_widget/CoustomButton/coustombtn.dart';
import '../../../global_widget/CustomHading/custom_title.dart';
import '../../../global_widget/CustomPolicy/custom_policy.dart';
import '../../../global_widget/Divider/dvider.dart';
import '../../../global_widget/From/custom_from.dart';
import '../../../global_widget/bottomloginsinuptotle/buttom_title.dart';
import '../../../global_widget/errotext/errotext.dart';
import '../controllers/login_sinup_page_controller.dart';

class SinUpView extends StatelessWidget {
  SinUpView({super.key});
  final controller = Get.find<LoginSinUpPageController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 60),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomHading(
                      title: StaticString.sinupPageTitle,
                      subtitle: StaticString.sinupPageSubTitle,
                    ),
                    SizedBox(height: 25),
                    CustomFrom(
                      loginTitle: StaticString.firstNameTitle,
                      loginHent: StaticString.firstNameheint,
                      isPassword: false,
                      controller: controller.fNameC,
                      horizontalpd: 15,
                      verticalpd: 0,
                      validator: (value) => controller.validateNameAdre(value,true), mainController: controller,
                    ),
                    ErroText.erroWarning(controller.fNameError),
                    SizedBox(height: 10),
                    CustomFrom(
                      loginTitle: StaticString.lastNameTitle,
                      loginHent: StaticString.lastNameheint,
                      isPassword: false,
                      controller: controller.lNameC,
                      horizontalpd: 15,
                      verticalpd: 0, mainController: controller,
                    ),
                    SizedBox(height: 10),
                    CustomFrom(
                      loginTitle: StaticString.emailTitle,
                      loginHent: StaticString.emailHent,
                      isPassword: false,
                      controller: controller.emailC,
                      horizontalpd: 15,
                      verticalpd: 0,
                      validator: (value) => controller.validator(value,true,false), mainController: controller,
                    ),
                    ErroText.erroWarning(controller.emailError),
                    SizedBox(height: 10),
                    CustomFrom(
                      loginTitle: StaticString.address,
                      loginHent: StaticString.addressHent,
                      isPassword: false,
                      controller: controller.adressC,
                      horizontalpd: 15,
                      verticalpd: 0,
                        validator: (value) => controller.validateNameAdre(value,false), mainController: controller,
                    ),
                    ErroText.erroWarning(controller.adressError),
                    SizedBox(height: 10),
                    CustomFrom(
                      loginTitle: StaticString.passWordTitle,
                      loginHent: StaticString.passWordhent,
                      isPassword: true,
                      controller: controller.passC,
                      horizontalpd: 15,
                      verticalpd: 0,
                      validator: (value) => controller.validator(value,false,false), mainController: controller,
                    ),
                    ErroText.erroWarning(controller.passError),
                    SizedBox(height: 10),
                    CustomFrom(
                      loginTitle: StaticString.confirmpassword,
                      loginHent: StaticString.passWordhent,
                      isPassword: true,
                      controller: controller.conPassC,
                      horizontalpd: 15,
                      verticalpd: 0,
                      validator: (value) => controller.validator(value,false,true), mainController: controller,
                    ),
                    ErroText.erroWarning(controller.confPassError),
                    CustomPolicy(
                      controller: controller.remember,
                      title: StaticString.policy,
                      fontSiz: 10,
                    ),
                    Dvider(diverTitle: StaticString.orTitle),
                    SizedBox(height: 10),
                    ButtomTitle(
                      title1: StaticString.alreadyaccount,
                      title2: StaticString.logInsubTitle,
                      onTap: () => Get.toNamed(Routes.LOGIN_PAGE),
                    ),
                    SizedBox(height: 10),
                    CoustomBtn(
                      onTap: () {

                       bool login= controller.login();
                        login?Get.toNamed(Routes.VERIFY_PAGE):null;
                      },
                      btnTitle: StaticString.continue_btntitle,
                      arro: false,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// SinUpView
