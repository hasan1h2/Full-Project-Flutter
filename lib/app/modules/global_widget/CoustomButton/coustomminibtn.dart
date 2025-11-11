import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../data/utils/static_colors/static_colors.dart';
class CustomMiniBtn extends StatelessWidget {
  const CustomMiniBtn({
    super.key,
    required this.btnTitle,
    required this.onTap,
    required this.btnIcon,
    required this.height,
    required this.width,
    required this.bdColor,
  });
  final String btnTitle;
  final String btnIcon;
  final VoidCallback onTap;
  final double height;
  final double width;
  final int bdColor;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        width: width,
        height: height,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: Color(StaticColors.whiteColor),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            width: 1,
            color: Color(bdColor),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(btnIcon, width: 22),
            const SizedBox(width: 6),
            Text(
              btnTitle,
              style: TextStyle(
                color: Color(StaticColors.primaryTextColor),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
