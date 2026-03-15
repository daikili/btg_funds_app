import 'package:btg_funds_app/config/constants/app_strings.dart';
import 'package:btg_funds_app/features/funds/presentation/widgets/card_fund.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../common/common.dart';
import '../../domain/domain.dart';
import '../providers/funds_notifier.dart';

class AvailableFundsView extends ConsumerStatefulWidget {
  const AvailableFundsView({super.key});

  static const name = "/available-funds-view";

  @override
  ConsumerState<AvailableFundsView> createState() => _AvailableFundsViewState();
}

class _AvailableFundsViewState extends ConsumerState<AvailableFundsView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final status = ref.read(fundsProvider).status;
      if (status == FundsStatus.initial || status == FundsStatus.error) {
        ref.read(fundsProvider.notifier).loadFunds();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(fundsProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: AppText(
            text: AppStrings.availableFunds,
            fontSize: 22,
            fontType: WeightType.bold,
          ),
        ),

        if (state.status == FundsStatus.loading)
          const Center(child: CircularProgressIndicator()),

        if (state.status == FundsStatus.success)
          Expanded(
            child: ListView.builder(
              itemCount: state.funds.length,
              itemBuilder: (context, index) {
                Fund fund = state.funds[index];
                return CardFund(fund: fund);
              },
            ),
          ),

        if (state.status == FundsStatus.error)
          const NotResultsTemplate(title: AppStrings.noFundsFound),
      ],
    );
  }
}
