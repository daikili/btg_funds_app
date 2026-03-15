import 'package:flutter/material.dart';
import '../../../config/config.dart';
import 'package:another_flushbar/flushbar.dart';

class AppSnackBar {
  AppSnackBar._();

  static void showError(BuildContext context, String message) {
    _show(context, message, isError: true);
  }

  static void showSuccess(BuildContext context, String message) {
    _show(context, message, isError: false);
  }

  static void _show(
    BuildContext context,
    String message, {
    required bool isError,
  }) {
    Flushbar(
      message: message,
      messageColor: Colors.white,
      backgroundColor: isError ? AppColors.cff0000 : AppColors.c003584,
      flushbarPosition: FlushbarPosition.TOP,
      borderRadius: BorderRadius.circular(10),
      duration: const Duration(seconds: 2),
    ).show(context);
  }
}
