import 'package:btg_funds_app/features/transactions/extensions/transaction_history_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../common/common.dart';
import '../../config/config.dart';
import '../funds/domain/entities/transaction.dart';
import '../funds/presentation/providers/funds_notifier.dart';

class TransactionHistoryView extends ConsumerStatefulWidget {
  const TransactionHistoryView({super.key});

  static const name = "/transaction-history";

  @override
  ConsumerState<TransactionHistoryView> createState() =>
      _TransactionHistoryViewState();
}

class _TransactionHistoryViewState
    extends ConsumerState<TransactionHistoryView> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(fundsProvider);
    final transactions = state.transactions.reversed.toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: AppText(
            text: AppStrings.transactionHistory,
            fontSize: 22,
            fontType: WeightType.bold,
          ),
        ),
        Expanded(
          child: transactions.isEmpty
              ? NotResultsTemplate(title: AppStrings.noTransactions)
              : ListView.builder(
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    FundTransaction item = transactions[index];

                    return AppCard(
                      child: Row(
                        children: [
                          Icon(item.icon, color: item.stateColor),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                text: item.fund.name ?? '',
                                fontSize: 16,
                                fontType: WeightType.bold,
                              ),

                              AppText(
                                text:
                                    '${AppStrings.amount} ${CopFormatter.formatPrice(item.amount.toString())} \n${DateFormatter.format(item.date.toString())}',
                                fontSize: 14,
                                fontType: WeightType.regular,
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
