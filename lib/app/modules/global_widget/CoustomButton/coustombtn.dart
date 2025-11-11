import 'package:flutter/material.dart';

import '../../../data/utils/static_colors/static_colors.dart';
class CoustomBtn extends StatelessWidget {
  const CoustomBtn({super.key, required this.btnTitle, required this.onTap, required this.arro});
  final String btnTitle;
  final VoidCallback onTap;
  final bool arro;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 44,
        decoration: BoxDecoration(color: Color(StaticColors.brandColor),borderRadius: BorderRadius.circular(6)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(btnTitle,style: TextStyle(color: Color(StaticColors.whiteColor),fontSize: 14,fontWeight: FontWeight.w600),),
            SizedBox(height: 10,),
            arro ?Icon(Icons.arrow_forward_ios_rounded,size: 14,color: Color(StaticColors.whiteColor),):Icon(null)

          ],
        ),
      ),
    );
  }
}
