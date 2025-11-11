import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_img/static_img.dart';
import '../../../data/utils/static_string/static_string.dart';
import '../../../data/utils/static_style/staticstyle.dart';
import '../../../routes/app_pages.dart';
import '../../global_widget/customBottomNav/custom_bottom_nav.dart';
import '../../profile_page/views/main_profile_page_view.dart';
import '../../task_details_page/views/add_task_view.dart';
import '../../task_details_page/views/edit_task_view.dart';
import 'home_view.dart';

class MainHomeView extends StatelessWidget {
  MainHomeView({super.key});

  // HomeView itself doesn't need TaskDetailsPageController
  // Controller only when you go to TaskDetailsPageView

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNav(
        pages: [HomeView(), AddTaskView(),MainProfilePageView()],
        items: [
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(StaticImg.home, width: 26),
            ),
            label: "home",
            activeIcon: CircleAvatar(
              maxRadius: 30,
              backgroundColor: Color(StaticColors.brandColor),
              child: SvgPicture.asset(StaticImg.home, width: 26),
            ),
          ),
          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(StaticImg.add, width: 26),
            ),
            label: StaticString.addTask,
            activeIcon: CircleAvatar(
              maxRadius: 30,
              backgroundColor: Color(StaticColors.brandColor),
              child: SvgPicture.asset(StaticImg.add, width: 26),
            ),
          ),BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(StaticImg.profile1, width: 26),
            ),
            label: StaticString.profile1,
            activeIcon: CircleAvatar(
              maxRadius: 30,
              backgroundColor: Color(StaticColors.brandColor),
              child: SvgPicture.asset(StaticImg.profile1, width: 26),
            ),
          ),

        ],
      ),
    );
  }
}

// SvgPicture.asset(StaticImg.taskd, width: 26),
