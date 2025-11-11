import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../data/utils/static_colors/static_colors.dart';
import '../../../data/utils/static_string/static_string.dart';
import '../../../routes/app_pages.dart';
import '../../global_widget/CoustomAppbar/coustomappbar.dart';
import '../../global_widget/CoustomButton/coustombtn.dart';
import '../../global_widget/indicator/indicator.dart';
import '../controllers/welcome_page_controller.dart';


class WelcomePageView extends StatelessWidget {
  WelcomePageView({super.key});
  final controller = Get.find<WelcomePageController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: PageView.builder(
          itemCount: StaticString.welcomePage.length,
          scrollDirection: Axis.horizontal,
          controller: controller.pageController,
          physics: NeverScrollableScrollPhysics(),
          onPageChanged: (index) => controller.pageIndex.value = index,
          itemBuilder: (context, index) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CoustomAppbar(),
                Image.asset(
                  StaticString.welcomePage[index]['img'],
                  fit: BoxFit.contain,
                ),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20,),
                  child: Column(
                    children: [
                      Text(
                        StaticString.welcomePage[index]['title'],
                        style: TextStyle(
                          fontSize: 20,
                          color: Color(StaticColors.primaryTextColor),
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 10),
                      Text(
                        StaticString.welcomePage[index]['sibtitle'],
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(StaticColors.secondaryTextColor),
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 20),

                      // Indicator
                      Indicator.indicator(controller.pageController ),
                    ],
                  ),
                ),

                // Button
                Padding(
                  padding: const EdgeInsets.only(bottom: 40,top: 120,right: 20,left: 20),
                  child: CoustomBtn(
                    btnTitle: StaticString.welcomePage[index]['btnTitle'],
                    onTap: () {
                      controller.nextPage(StaticString.welcomePage.length);
                     index==2? Get.toNamed(Routes.LOGIN_PAGE):null;
                    },
                    arro: true,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
