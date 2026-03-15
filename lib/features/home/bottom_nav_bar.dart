import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../config/config.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
          icon: Icon(Icons.list_alt),
          label: AppStrings.funds,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history),
          label: AppStrings.history,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: AppStrings.profile,
        ),
      ],
      currentIndex: _calculateSelectedIndex(context),
      selectedItemColor: AppColors.c003584,
      onTap: (index) => _onItemTapped(index, context),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/available-funds-view')) {
      return 0;
    }
    if (location.startsWith('/transaction-history')) {
      return 1;
    }
    if (location.startsWith('/profile-view')) {
      return 2;
    }
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/available-funds-view');
        break;
      case 1:
        context.go('/transaction-history');
        break;
      case 2:
        context.go('/profile-view');
        break;
    }
  }
}
