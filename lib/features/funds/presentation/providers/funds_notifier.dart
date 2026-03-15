import 'package:btg_funds_app/features/funds/data/repository/funds_repository_impl.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../common/common.dart';
import '../../../../config/config.dart';
import '../../data/data.dart';
import '../../domain/domain.dart';
part 'funds_notifier.g.dart';
part 'funds_state.dart';

// Datasource provider
@riverpod
FundsDatasource fundsDatasource(Ref ref) {
  return FundsDatasourceImpl();
}

// Repository provider
@riverpod
FundsRepository fundsRepository(Ref ref) {
  return FundsRepositoryImpl(datasource: ref.watch(fundsDatasourceProvider));
}

// Notifier
@Riverpod(keepAlive: true)
class FundsNotifier extends _$FundsNotifier {
  @override
  FundsState build() {
    return FundsState.initial();
  }

  Future<void> version() async {
    final version = await AppVersion.getVersion();
    state = state.copyWith(version: version);
  }

  // Load funds
  Future<void> loadFunds() async {
    final repository = ref.read(fundsRepositoryProvider);

    state = state.copyWith(status: FundsStatus.loading);

    try {
      final funds = await repository.getFunds();

      state = state.copyWith(status: FundsStatus.success, funds: funds);
    } catch (e) {
      state = state.copyWith(status: FundsStatus.error);
    }
  }

  void setNotificationType(NotificationType notificationType) {
    state = state.copyWith(notificationType: notificationType);
  }

  Future<void> validateNotificationType(BuildContext context, Fund fund) async {
    state = state.copyWith(loading: true);

    if (state.notificationType == null ||
        state.notificationType == NotificationType.none) {
      //is obligatory to select a notification type
      AppSnackBar.showError(context, AppStrings.selectNotificationError);
      await Future.delayed(const Duration(seconds: 2));
      state = state.copyWith(loading: false);
      return;
    } else {
      if (fund.subscribed) {
        //unsubscribe
        unsubscribeFromFund(fund);
      } else {
        //subscribe
        subscribeToFund(fund, notificationType: state.notificationType);
      }
    }

    //reset notification type
    setNotificationType(NotificationType.none);
    state = state.copyWith(loading: false);
    context.pop();
  }

  void subscribeToFund(Fund fund, {NotificationType? notificationType}) {
    //If the user does not have enough money to subscribe to the fund, return
    if (state.userBalance < (fund.minimumAmount ?? 0)) return;

    /*Formula for Ending Balance
    updatedBalance = (userBalance - minimumFund)
    */
    final updatedBalance = state.userBalance - (fund.minimumAmount ?? 0);

    //Update the fund to subscribed
    final updatedFunds = state.funds.map((f) {
      if (f.id == fund.id) {
        return f.copyWith(subscribed: true);
      }
      return f;
    }).toList();

    final newTransaction = FundTransaction(
      fund: fund,
      amount: fund.minimumAmount ?? 0,
      type: TransactionType.subscribe,
      notificationType: notificationType,
      date: DateTime.now(),
    );

    //saved
    state = state.copyWith(
      userBalance: updatedBalance,
      funds: updatedFunds,
      transactions: [...state.transactions, newTransaction],
    );
  }

  //The balance returns
  void unsubscribeFromFund(Fund fund) {
    //add the value of the fund to the user balance
    final updatedBalance = state.userBalance + (fund.minimumAmount ?? 0);
    //Update the fund to not subscribed
    final updatedFunds = state.funds.map((f) {
      if (f.id == fund.id) {
        return f.copyWith(subscribed: false);
      }
      return f;
    }).toList();

    final newTransaction = FundTransaction(
      fund: fund,
      amount: fund.minimumAmount ?? 0,
      type: TransactionType.cancel,
      date: DateTime.now(),
    );
    //saved
    state = state.copyWith(
      userBalance: updatedBalance,
      funds: updatedFunds,
      transactions: [...state.transactions, newTransaction],
    );
  }
}
