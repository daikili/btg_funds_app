import 'package:flutter/material.dart';
import '../../common.dart';

class NotResultsTemplate extends StatelessWidget {
  final String title;
  const NotResultsTemplate({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AppText(text: title, fontSize: 16, fontType: WeightType.regular),
    );
  }
}
