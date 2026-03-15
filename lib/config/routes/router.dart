import 'package:btg_funds_app/features/funds/presentation/views/available_funds_view.dart';
import 'package:btg_funds_app/features/home/home_main.dart';
import 'package:btg_funds_app/features/onboarding/splash_view.dart';
import 'package:btg_funds_app/features/profile/profile_view.dart';
import 'package:btg_funds_app/features/transactions/transaction_history_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: SplashView.name,
      builder: (context, state) => const SplashView(),
    ),
    ShellRoute(
      builder: (context, state, child) => HomeMain(child: child),
      routes: [
        GoRoute(
          path: '/available-funds-view',
          name: AvailableFundsView.name,
          builder: (context, state) => const AvailableFundsView(),
        ),
        GoRoute(
          path: '/transaction-history',
          name: TransactionHistoryView.name,
          builder: (context, state) => const TransactionHistoryView(),
        ),
        GoRoute(
          path: '/profile-view',
          name: ProfileView.name,
          builder: (context, state) => const ProfileView(),
        ),
      ],
    ),
  ],
);
