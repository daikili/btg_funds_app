import 'package:btg_funds_app/config/theme/colors/app_colors.dart';
import 'package:flutter/material.dart';

class AppLoading extends StatelessWidget {
  const AppLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.black.withAlpha(100),
        body: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: Center(
            child: CircularProgressIndicator(color: AppColors.c1ba302),
          ),
        ),
      ),
    );
  }
}
