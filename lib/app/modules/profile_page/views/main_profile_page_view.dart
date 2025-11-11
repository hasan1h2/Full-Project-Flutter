import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:get/get.dart';
import 'package:task_manager/app/data/utils/static_colors/static_colors.dart';
import 'package:task_manager/app/data/utils/static_string/static_string.dart';
import 'package:task_manager/app/data/utils/static_style/staticstyle.dart';

import '../../../data/utils/static_img/static_img.dart';
import '../../../routes/app_pages.dart';
import '../../global_widget/coustom_profile_fild/coustom_profile_fild.dart';
import '../controllers/profile_page_controller.dart';

class MainProfilePageView extends GetView<ProfilePageController> {
  const MainProfilePageView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ProfilePageView'), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 250, // required for Positioned
              width: double.infinity,
              child: Stack(
                children: [
                  Positioned(
                    child: Image(
                      image: AssetImage(StaticImg.banar1),
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: -120,
                    left: 0,
                    right: 0,
                    top: 0,
                    child: Image(image: AssetImage(StaticImg.man1)),
                  ),
                ],
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: StaticString.profile.length,
              itemBuilder: (context, index) => Coustom_Profile_Fild(
                iconSvg: StaticString.profile[index]['iconSvg'],
                title: StaticString.profile[index]['title'],
                onTap: () {
                  index == 0 ? Get.toNamed(Routes.PRO_File_PAGE) : null;
                  index == 1 ? Get.toNamed(Routes.ACCOUNT_SETTING_PAGE) : null;
                  print(index);
                },
                isAcount: true,
              ),
            ),

            GestureDetector(
              onTap: () => controller.toggleMore(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 10,
                ),
                child: Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        StaticString.more,
                        style: StaticStyle.style(
                          16,
                          StaticColors.bgblack,
                          FontWeight.w500,
                        ),
                      ),
                      Icon(
                        controller.showMore.value
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Obx(
              () => controller.showMore.value
                  ? ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: StaticString.profileMore.length,
                      itemBuilder: (context, index) => Coustom_Profile_Fild(
                        iconSvg: StaticString.profileMore[index]['iconSvg'],
                        title: StaticString.profileMore[index]['title'],
                        onTap: () {
                          index == 0 ? Get.toNamed(Routes.POLICY_TERMS_HELP_PAGES) : null;
                          index == 1 ? Get.toNamed(Routes.POLICY_PAGES) : null;
                          index == 2 ? Get.toNamed(Routes.HELP_PAGES) : null;
                          index == 3 ? Get.toNamed(Routes.LOGIN_PAGE) : null;

                        },
                        isAcount: true,
                      ),
                    )
                  : const SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}
