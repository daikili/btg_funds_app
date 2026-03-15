import 'package:btg_funds_app/features/home/bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import '../../common/components/components.dart';

class HomeMain extends StatefulWidget {
  final Widget child;
  const HomeMain({super.key, required this.child});
  static const name = "/home-main";
  @override
  State<HomeMain> createState() => _HomeMainState();
}

class _HomeMainState extends State<HomeMain> {
  @override
  Widget build(BuildContext context) {
    return ScaffoldTemplate(
      header: HeaderMain(),
      body: widget.child,
      bottomNavigationBar: BottomNavBar(),
    );
  }
}
