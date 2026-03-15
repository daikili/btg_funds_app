import 'package:flutter/material.dart';

import '../../../config/config.dart';

class ScaffoldTemplate extends StatelessWidget {
  final Widget? header;
  final Widget body;
  final bool? loading;
  final GlobalKey<ScaffoldState>? scaffoldKey;
  final Widget? bottomNavigationBar;

  const ScaffoldTemplate({
    super.key,
    required this.body,
    this.header,
    this.loading,
    this.scaffoldKey,
    this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.c003584,
      child: SafeArea(
        child: Scaffold(
          key: scaffoldKey,
          bottomNavigationBar: bottomNavigationBar,
          resizeToAvoidBottomInset: true,
          appBar: header != null
              ? PreferredSize(
                  preferredSize: const Size.fromHeight(70),
                  child: header!,
                )
              : null,
          backgroundColor: AppColors.cFFFFFF,
          body: SafeArea(
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 20,
                        ),
                        child: body,
                      ),
                    ),
                  ],
                ),
                if (loading == true)
                  const Center(child: CircularProgressIndicator()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
