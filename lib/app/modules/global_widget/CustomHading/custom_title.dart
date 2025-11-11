import 'package:flutter/material.dart';

import '../../../data/utils/static_colors/static_colors.dart';

class CustomHading extends StatelessWidget {
  const CustomHading({super.key, required this.title, required this.subtitle});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w500,
            color: Color(StaticColors.primaryTextColor),
          ),
        ),
        SizedBox(height: 10),
        Text(
          subtitle,
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 14,
            color: Color(StaticColors.secondaryTextColor),
          ),
        ),
      ],
    );
  }
}
