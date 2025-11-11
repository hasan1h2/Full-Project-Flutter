import 'package:flutter/material.dart';

import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_string/static_string.dart';
import '../../../data/utils/static_style/staticstyle.dart';
class CustomPolicyPage extends StatelessWidget {
  const CustomPolicyPage({super.key, required this.title, required this.subTitle,  this.isHelp=true});
  final String title;
  final String subTitle;
  final bool isHelp;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10,horizontal: 20),
      margin: EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,style: StaticStyle.style(15, StaticColors.primaryTextColor, FontWeight.w600),),
          SizedBox(height: 5,),
          Text(subTitle,style: StaticStyle.style(14, StaticColors.grey, FontWeight.w400)),
        ],
      ),
    );
  }
}
