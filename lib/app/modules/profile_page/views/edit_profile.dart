import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/data/utils/static_colors/static_colors.dart';
import 'package:task_manager/app/data/utils/static_img/static_img.dart';

import '../../../data/utils/static_string/static_string.dart';
import '../../../routes/app_pages.dart';
import '../../global_widget/CoustomButton/coustombtn.dart';
import '../../global_widget/CustomHading/custom_title.dart';
import '../../global_widget/From/custom_from.dart';
import '../../global_widget/customtaskappbar/customtaskappbar.dart';
import '../controllers/profile_page_controller.dart';

class EditProfile extends StatelessWidget {
  EditProfile({super.key});
  final controller = Get.find<ProfilePageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: CustomTaskAppbar(
        taskTitle: StaticString.editPf,
        onTap:() =>   Get.back(),
        color: StaticColors.bgblack,
        rSvgIcon: StaticImg.editP,
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 60),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Form(
                // key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                  
                    Center(
                      child:Image(image: AssetImage(StaticImg.profile))
                    ),
                    
                    
                    SizedBox(height: 25),
                    CustomFrom(
                      loginTitle: StaticString.firstNameTitle,
                      loginHent: StaticString.firstNameheint,
                      isPassword: false,
                      controller: controller.fNameC,
                      horizontalpd: 15,
                      verticalpd: 0,
                      // validator: (value) => controller.validateNameAdre(value,true),
                      mainController: controller,
                    ),
                    // ErroText.erroWarning(controller.fNameError),
                    SizedBox(height: 10),
                    CustomFrom(
                      loginTitle: StaticString.lastNameTitle,
                      loginHent: StaticString.lastNameheint,
                      isPassword: false,
                      controller: controller.lNameC,
                      horizontalpd: 15,
                      verticalpd: 0,
                      mainController: controller,
                    ),
                    SizedBox(height: 10),
                    CustomFrom(
                      loginTitle: StaticString.emailTitle,
                      loginHent: StaticString.emailHent,
                      isPassword: false,
                      controller: controller.emailC,
                      horizontalpd: 15,
                      verticalpd: 0,
                      // validator: (value) => controller.validator(value,true,false),
                      mainController: controller,
                    ),
                    // ErroText.erroWarning(controller.emailError),
                    SizedBox(height: 10),
                    CustomFrom(
                      loginTitle: StaticString.address,
                      loginHent: StaticString.addressHent,
                      isPassword: false,
                      controller: controller.adressC,
                      horizontalpd: 15,
                      verticalpd: 0,
                      // validator: (value) => controller.validateNameAdre(value, false),
                      mainController: controller,
                    ),
                    // ErroText.erroWarning(controller.adressError),

                    SizedBox(height: 20),
                    CoustomBtn(
                      onTap: () {
                        // bool login = controller.login();
                        // login ? Get.toNamed(Routes.VERIFY_PAGE) : null;
                      },
                      btnTitle: StaticString.update,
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
