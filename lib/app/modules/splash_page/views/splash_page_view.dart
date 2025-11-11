

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_img/static_img.dart';
import '../../../routes/app_pages.dart';

class SplashPageView extends StatelessWidget {
  const SplashPageView ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          alignment: Alignment.center,
          height: 200,
          width: 200,
          decoration: BoxDecoration(
            color: Color(StaticColors.brandColor),
            borderRadius: BorderRadius.circular(12),
          ),
          child: InkWell(
            onTap: () => Get.toNamed(Routes.WELCOME_PAGE),
            child: SvgPicture(SvgAssetLoader(StaticImg.check), width: 130),
          ),
        ),
      ),
    );
  }
}



