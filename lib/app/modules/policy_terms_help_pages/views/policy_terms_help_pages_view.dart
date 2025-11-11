import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:task_manager/app/data/utils/static_style/staticstyle.dart';

import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_img/static_img.dart';
import '../../../data/utils/static_string/static_string.dart';
import '../../global_widget/customtaskappbar/customtaskappbar.dart';
import '../controllers/policy_terms_help_pages_controller.dart';
import '../ineer_widget/custom_policy.dart';

class PolicyTermsHelpPagesView extends GetView<PolicyTermsHelpPagesController> {
  const PolicyTermsHelpPagesView({super.key});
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
        itemCount: StaticString.termsL.length,
        itemBuilder: (context, index) => CustomPolicyPage(
          title: StaticString.termsL[index]['title'],
          subTitle: StaticString.termsL[index]['subTitle'],
        ),
      ),
    );
  }
}
