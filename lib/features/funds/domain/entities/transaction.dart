import 'package:btg_funds_app/features/funds/domain/entities/enum/notification_type.dart';
import 'package:btg_funds_app/features/funds/domain/entities/enum/transaction_type.dart';
import 'package:btg_funds_app/features/funds/domain/entities/fund.dart';

class FundTransaction {
  final Fund fund;
  final double amount;
  final TransactionType type;
  final NotificationType? notificationType;
  final DateTime date;

  FundTransaction({
    required this.fund,
    required this.amount,
    required this.type,
    this.notificationType,
    required this.date,
  });
}
