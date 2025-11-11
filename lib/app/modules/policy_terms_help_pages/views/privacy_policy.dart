import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_img/static_img.dart';
import '../../../data/utils/static_string/static_string.dart';
import '../../global_widget/customtaskappbar/customtaskappbar.dart';
import '../ineer_widget/custom_policy.dart';
class PrivacyPolicy extends StatelessWidget {
  const PrivacyPolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomTaskAppbar(
        taskTitle: StaticString.terms,
        onTap: () => Get.back(),
        color: StaticColors.bgblack,
        rSvgIcon: StaticImg.editP,
      ),
      body: ListView.builder(
        itemCount: StaticString.policyL.length,
        itemBuilder: (context, index) => CustomPolicyPage(
          title: StaticString.policyL[index]['title'],
          subTitle: StaticString.policyL[index]['subTitle'],
        ),
      ),
    );
  }
}
