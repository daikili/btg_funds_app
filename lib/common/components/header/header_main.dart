import 'package:btg_funds_app/common/common.dart';
import 'package:btg_funds_app/config/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class HeaderMain extends StatelessWidget {
  const HeaderMain({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.c003584,
      height: 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Spacer(),
          //TODO anything thing here
          Spacer(),
        ],
      ),
    );
  }
}
