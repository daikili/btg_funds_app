import 'package:flutter/material.dart';

import '../../../../../config/config.dart';
import '../../funds/domain/entities/enum/transaction_type.dart';
import '../../funds/domain/entities/transaction.dart';

extension TransactionHistoryUI on FundTransaction {
  String get stateText => type == TransactionType.subscribe
      ? AppStrings.subscribed
      : AppStrings.notSubscribed;

  Color get stateColor =>
      type == TransactionType.subscribe ? AppColors.cff0000 : AppColors.c1ba302;

  IconData get icon => type == TransactionType.subscribe
      ? Icons.arrow_downward
      : Icons.arrow_upward;
}
