import 'package:flutter/material.dart';
import '../../../config/config.dart';
import '../../common.dart';

class AppText extends StatelessWidget {
  final String text;
  final bool? hideBox;
  final WeightType fontType;
  final double fontSize;
  final Color color;
  final bool currency;
  final TextAlign? textAlign;
  const AppText({
    super.key,
    required this.text,
    this.hideBox,
    this.fontType = WeightType.regular,
    this.fontSize = 16,
    this.color = AppColors.c000000,
    this.currency = false,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    final String value = currency ? CopFormatter.formatPrice(text) : text;

    return Visibility(
      visible: hideBox ?? validateString(value),
      child: Text(
        value,
        textAlign: textAlign,
        style: TextStyle(
          fontWeight: fontWeight(),
          fontSize: fontSize,
          color: color,
        ),
      ),
    );
  }

  FontWeight fontWeight() {
    switch (fontType) {
      case WeightType.bold:
        return FontWeight.bold;
      case WeightType.medium:
        return FontWeight.w500;
      case WeightType.regular:
        return FontWeight.w400;
    }
  }

  static bool validateString(String? value) {
    return value != null && value.trim().isNotEmpty;
  }
}
