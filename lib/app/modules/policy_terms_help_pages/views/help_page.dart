import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:task_manager/app/data/utils/static_style/staticstyle.dart';

import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_img/static_img.dart';
import '../../../data/utils/static_string/static_string.dart';
import '../../global_widget/customtaskappbar/customtaskappbar.dart';
import '../controllers/policy_terms_help_pages_controller.dart';
import '../ineer_widget/custom_policy.dart';

class HelpPage extends StatelessWidget {
  HelpPage({super.key});
  final controller = Get.find<PolicyTermsHelpPagesController>();
  // PolicyTermsHelpPagesController
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomTaskAppbar(
        taskTitle: StaticString.helpS,
        onTap: () => Get.back(),
        color: StaticColors.bgblack,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              StaticString.fAQs,
              style: StaticStyle.style(16, StaticColors.grey, FontWeight.w500),
            ),
            SizedBox(height: 20),
            ListView.builder(
              shrinkWrap: true,
              itemCount: 4,
              itemBuilder: (context, index) => Card(
                color: Color(StaticColors.whiteColor),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () => controller.toggleMore(),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 15,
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
                          ? Column(
                              children: [
                                Divider(
                                  thickness: 0.9,
                                  color: Color(StaticColors.brandColor),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 10,
                                  ),
                                  child: Text(
                                    StaticString.helpSD,
                                    style: StaticStyle.style(
                                      15,
                                      StaticColors.grey,
                                      FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : const SizedBox(),
                    ),
                  ],
                ),
              ),
            ),

            Text(StaticString.needMHp,style: StaticStyle.style(
              16,
              StaticColors.grey,
              FontWeight.w500,
            ),),

            SizedBox(
              child: Card(
                color: Color(StaticColors.whiteColor),
                margin:  EdgeInsets.symmetric(vertical: 20),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20,vertical: 30),
                  child: Row(
                    children: [
                      SvgPicture.asset(StaticImg.help1,width: 38,),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(StaticString.hEmailTitle,style: StaticStyle.style(
                                14,
                                StaticColors.grey,
                                FontWeight.bold,
                              )),
                              Text(StaticString.hEmail,style: StaticStyle.style(
                                13,
                                StaticColors.grey,
                                FontWeight.w500,
                              )),
                            ],
                          ),
                          SizedBox(height: 10,),
                          Text(StaticString.hSubTitle,style: StaticStyle.style(
                            14,
                            StaticColors.grey,
                            FontWeight.w500,
                          ),textAlign: TextAlign.justify,)
                        ],
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
