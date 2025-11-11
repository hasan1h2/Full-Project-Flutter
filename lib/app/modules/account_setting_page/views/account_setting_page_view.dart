import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_img/static_img.dart';
import '../../../data/utils/static_string/static_string.dart';
import '../../../routes/app_pages.dart';
import '../../global_widget/coustom_profile_fild/coustom_profile_fild.dart';
import '../../global_widget/customtaskappbar/customtaskappbar.dart';
import '../controllers/account_setting_page_controller.dart';

class AccountSettingPageView extends GetView<AccountSettingPageController> {
  const AccountSettingPageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomTaskAppbar(
        taskTitle: StaticString.accountSetting,
        onTap:() =>   Get.back(),
        color: StaticColors.bgblack,
      ),
      body:ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: StaticString.accountSe.length,
        itemBuilder: (context, index) => SizedBox(
          child: Padding(
            padding: EdgeInsets.only(top: 8),
            child: Coustom_Profile_Fild(
              iconSvg: StaticString.accountSe[index]['iconSvg'],
              title: StaticString.accountSe[index]['title'],
              onTap: () {
                index == 0 ? Get.toNamed(Routes.CHANGE_PASSWORD_PAGE) : null;
                print(index);
              },height: 70,  isAcount: index==1?false:true,
            ),
          ),
        ),
      )
    );
  }
}
