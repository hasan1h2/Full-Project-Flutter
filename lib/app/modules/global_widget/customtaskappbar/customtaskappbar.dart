import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_img/static_img.dart';
import '../../../data/utils/static_style/staticstyle.dart';

class CustomTaskAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomTaskAppbar({
    super.key,
    required this.taskTitle,
    required this.onTap,
    required this.color,
    this.fSiz = 16,
    this.onTapR,
    this.isRArro = false,
    this.rSvgIcon = "",
  });

  final String taskTitle;
  final VoidCallback onTap;
  final VoidCallback? onTapR;
  final int color;
  final double fSiz;
  final bool isRArro;
  final String rSvgIcon;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListTile(
        leading: InkWell(
          onTap: onTap,
          child: CircleAvatar(
            maxRadius: 20,
            backgroundColor: Color(StaticColors.softWhite),
            child: SvgPicture.asset(
              StaticImg.arrom,
              // width: 80,
            ),
          ),
        ),
        title: Center(
          child: Text(
            taskTitle,
            style: StaticStyle.style(fSiz, color, FontWeight.w500),
          ),
        ),
        trailing: isRArro
            ? InkWell(
                onTap: onTapR,
                child: CircleAvatar(
                  maxRadius: 22,
                  backgroundColor: Color(StaticColors.softWhite),
                  child: SvgPicture.asset(rSvgIcon, width: 20),
                ),
              )
            : const SizedBox(width: 30),
      ),

      // Padding(
      //   padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      // child: Row(
      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //   children: [
      //
      //     InkWell(
      //       onTap: onTap,
      //       child: SvgPicture.asset(
      //         StaticImg.arroo,fit: BoxFit.cover,width: 80,
      //       ),
      //     ),
      //
      //     Expanded(
      //       child: Center(
      //         child: Text(
      //           taskTitle,
      //           style: StaticStyle.style(
      //             fSiz,
      //             color,
      //             FontWeight.w500,
      //           ),
      //         ),
      //       ),
      //     ),
      //
      //     isRArro
      //         ? InkWell(
      //       onTap: onTapR,
      //       child: SvgPicture.asset(
      //         rSvgIcon,
      //         width: 30,
      //       ),
      //     )
      //         : const SizedBox(width: 30),
      //   ],
      // ),
      // ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight );
}
