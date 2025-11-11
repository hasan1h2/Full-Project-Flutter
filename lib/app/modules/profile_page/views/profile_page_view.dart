import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/data/utils/static_colors/static_colors.dart';
import 'package:task_manager/app/data/utils/static_img/static_img.dart';
import 'package:task_manager/app/data/utils/static_string/static_string.dart';
import 'package:task_manager/app/data/utils/static_style/staticstyle.dart';
import '../../../routes/app_pages.dart';
import '../../global_widget/coustom_profile_fild/coustom_profile_fild.dart';
import '../../global_widget/customtaskappbar/customtaskappbar.dart';

class ProfilePageView extends StatelessWidget {
  const ProfilePageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomTaskAppbar(
        taskTitle: StaticString.myProFile,
        onTap:() =>   Get.back(),
        color: StaticColors.brandColor,
        rSvgIcon: StaticImg.editP,isRArro: true,onTapR: () => Get.toNamed(Routes.EDIT_PROFILE_PAGE),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 15),
        child: Column(
          children: [
            Center(
              child: CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage(StaticImg.man1),
              ),
            ),
            SizedBox(height: 10,),
            Text(StaticString.pfName,style: StaticStyle.style(20, StaticColors.bgblack, FontWeight.w600),),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: StaticString.myprofile.length,
              itemBuilder: (context, index) => SizedBox(
                child: Coustom_Profile_Fild(
                  iconSvg: StaticString.myprofile[index]['iconSvg'],
                  title: StaticString.myprofile[index]['title'],
                  onTap: () {
                    index == 0 ? Get.toNamed(Routes.PRO_File_PAGE) : null;
                    print(index);
                  },isArro: false,isLine: true,height: 60,isAcount: true,
                ),
              ),
            )

          ],
        ),
      ),
    );
  }
}
