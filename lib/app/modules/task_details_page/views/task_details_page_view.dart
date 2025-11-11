import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_img/static_img.dart';
import '../../../data/utils/static_string/static_string.dart';
import '../../../data/utils/static_style/staticstyle.dart';
import '../../../routes/app_pages.dart';
import '../../global_widget/CoustomButton/coustomminibtn.dart';
import '../../global_widget/customtaskappbar/customtaskappbar.dart';
import '../controllers/task_details_page_controller.dart';

class TaskDetailsPageView  extends StatelessWidget {
 TaskDetailsPageView({super.key});
  final mainController = Get.find<TaskDetailsPageController>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 60),
        child: Column(
          children: [
            CustomTaskAppbar(
              taskTitle: StaticString.tasksDetails,
              onTap: () => Get.back(), color: StaticColors.bgblack,
            ),
            Card(
              color: Color(StaticColors.whiteColor),
              child: Padding(
                padding:EdgeInsets.symmetric(vertical: 20,horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SvgPicture(
                          SvgAssetLoader(StaticImg.tasktitle),
                          width: 26,
                        ),
                        SizedBox(width: 10,),
                        Text(
                          StaticString.tasksTitle,
                          style: StaticStyle.style(
                            14,
                            StaticColors.forgr,
                            FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 38,bottom: 5,top: 5),
                      child: Text(
                        StaticString.tasksSubTitle,
                        style: StaticStyle.style(
                          12,
                          StaticColors.secondaryTextColor,
                          FontWeight.w500,
                        ),
                      ),
                    ),

                    Divider(
                      thickness: 0.9,
                      color: Color(StaticColors.brandColor),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        SvgPicture(
                          SvgAssetLoader(StaticImg.tasktitle),
                          width: 26,
                        ),
                        SizedBox(width: 10,),
                        Text(
                          StaticString.taskDescription,
                          style: StaticStyle.style(
                            14,
                            StaticColors.forgr,
                            FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 38,bottom: 5,top: 6),
                      child: Text(
                        StaticString.taskSubDescription,
                        style: StaticStyle.style(
                          12,
                          StaticColors.secondaryTextColor,
                          FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(width: 10,),
                    Divider(
                      thickness: 0.5,
                      color: Color(StaticColors.brandColor),
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        CustomMiniBtn(btnTitle:StaticString.deleteTask, onTap: () { Get.toNamed(Routes.ADD_TASK_VIEW) ;},   height: 45, width: 130, bdColor: StaticColors.red, btnIcon: StaticImg.delete ,),
                        SizedBox(width: 10,),
                        CustomMiniBtn(btnTitle:StaticString.editTask, onTap: () {Get.toNamed(Routes.EDIT_TASK_VIEW) ;  },   height: 45, width: 130, bdColor: StaticColors.brandColor, btnIcon: StaticImg.edit ,)

                      ],
                    )

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

