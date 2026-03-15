import 'dart:async';
import 'package:animate_do/animate_do.dart';
import 'package:btg_funds_app/features/funds/presentation/views/available_funds_view.dart';
import 'package:flutter/material.dart';
import 'package:btg_funds_app/config/config.dart';
import 'package:go_router/go_router.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  static const name = "/";
  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      redirect();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.c003584,
      body: Center(
        child: FadeInDown(
          animate: true,
          child: Image.asset('assets/images/logo.png', width: 200, height: 200),
        ),
      ),
    );
  }

  void redirect() {
    Timer(const Duration(seconds: 1), () {
      context.goNamed(AvailableFundsView.name);
    });
  }
}
