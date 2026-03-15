import 'package:btg_funds_app/features/funds/presentation/views/extensions/fund_extension.dart';
import 'package:btg_funds_app/features/funds/presentation/widgets/modals/subscribe_fund_modal.dart';
import 'package:btg_funds_app/features/funds/presentation/widgets/modals/unsubscribe_fund_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/funds_notifier.dart';

import '../../../../common/common.dart';
import '../../../../config/config.dart';
import '../../domain/domain.dart';

class CardFund extends ConsumerStatefulWidget {
  final Fund fund;
  const CardFund({super.key, required this.fund});

  @override
  ConsumerState<CardFund> createState() => _CardFundState();
}

class _CardFundState extends ConsumerState<CardFund> {
  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //->Header
          Row(
            children: [
              const Icon(
                Icons.credit_card_outlined,
                size: 25,
                color: AppColors.c003584,
              ),
              const SizedBox(width: 10),
              AppText(
                text: widget.fund.name ?? '',
                fontSize: 16,
                fontType: WeightType.medium,
              ),
            ],
          ),
          const Divider(height: 24, thickness: 1),

          //-> Value minimum
          LabelValueRow(
            title: AppStrings.valueMinimum,
            child: AppText(
              text: widget.fund.minimumAmount.toString(),
              fontSize: 16,
              currency: true,
              textAlign: TextAlign.right,
              fontType: WeightType.medium,
            ),
          ),

          //-> Category
          LabelValueRow(
            title: AppStrings.category,
            child: AppBadge(
              text: widget.fund.category ?? '',
              backgroundColor: AppColors.c7b93ff,
              textColor: AppColors.cFFFFFF,
            ),
          ),

          //-> State
          LabelValueRow(
            title: AppStrings.state,
            child: AppBadge(
              text: widget.fund.stateText,
              backgroundColor: widget.fund.stateColor,
              textColor: AppColors.cFFFFFF,
            ),
          ),
          const SizedBox(height: 18),

          //-> Button
          AppButton(
            onPressed: _handleSubscription,
            text: widget.fund.buttonText,
            backgroundColor: widget.fund.buttonColor,
            textColor: AppColors.cFFFFFF,
          ),
        ],
      ),
    );
  }

  void _handleSubscription() {
    //reset data
    ref.read(fundsProvider.notifier).setNotificationType(NotificationType.none);
    if (widget.fund.subscribed) {
      showDialog(
        context: context,
        builder: (_) => UnsubscribeFundModal(fund: widget.fund),
      );
    } else {
      final state = ref.read(fundsProvider);
      // If user balance is less than the minimum amount, show error
      if (state.userBalance < (widget.fund.minimumAmount ?? 0)) {
        AppSnackBar.showError(context, AppStrings.insufficientBalance);
      } else {
        showDialog(
          context: context,
          builder: (_) => SubscribeFundModal(fund: widget.fund),
        );
      }
    }
  }
}
