import 'package:flutter/material.dart';
import 'package:get/get.dart' show Obx;
import 'package:get/get_rx/src/rx_types/rx_types.dart';

import '../../../data/utils/static_colors/static_colors.dart';

class CustomPolicy extends StatelessWidget {
  const CustomPolicy({
    super.key,
    required this.controller,
    required this.title,
    required this.fontSiz,
  });
  final String title;
  final double fontSiz;
  final RxBool controller;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Obx(
          () => Checkbox(
            value: controller.value,
            onChanged: (bool? newValue) {
              controller.value = newValue ?? false;
              print(controller.value);
            },
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: fontSiz,
            color: Color(StaticColors.grey),
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
