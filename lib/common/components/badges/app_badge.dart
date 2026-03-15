import 'package:btg_funds_app/config/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

import '../../common.dart';

class AppBadge extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final EdgeInsets padding;
  final double borderRadius;
  const AppBadge({
    super.key,
    required this.text,
    this.backgroundColor = AppColors.cFFFFFF,
    this.textColor = AppColors.c000000,
    this.padding = const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
    this.borderRadius = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: AppText(
        text: text,
        fontSize: 16,
        color: textColor,
        fontType: WeightType.medium,
      ),
    );
  }
}
