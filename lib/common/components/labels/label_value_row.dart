import 'package:btg_funds_app/common/enums/weight_type.dart';
import 'package:btg_funds_app/config/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';
import '../components.dart';

class LabelValueRow extends StatelessWidget {
  final String title;
  final Widget child;
  const LabelValueRow({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(
            text: title,
            fontSize: 16,
            fontType: WeightType.regular,
            color: AppColors.c636060,
          ),
          Spacer(),
          child,
        ],
      ),
    );
  }
}
