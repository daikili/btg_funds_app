import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../common/common.dart';
import '../../../../../config/config.dart';
import '../../../domain/domain.dart';
import '../../providers/funds_notifier.dart';

class UnsubscribeFundModal extends ConsumerStatefulWidget {
  final Fund fund;
  const UnsubscribeFundModal({super.key, required this.fund});

  @override
  ConsumerState<UnsubscribeFundModal> createState() =>
      _UnsubscribeFundModalState();
}

class _UnsubscribeFundModalState extends ConsumerState<UnsubscribeFundModal> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(fundsProvider);
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.black.withAlpha(100),
          body: Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 35),
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.cFFFFFF,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: widget.fund.name ?? '',
                        fontSize: 16,
                        fontType: WeightType.bold,
                      ),
                      const SizedBox(height: 10),
                      const AppText(
                        text: AppStrings.cancelSubscriptionConfirm,
                        fontSize: 16,
                        fontType: WeightType.regular,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          text: AppStrings.cancel,
                          backgroundColor: AppColors.c636060.withAlpha(150),
                          textColor: AppColors.cFFFFFF,
                          onPressed: () => context.pop(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: AppButton(
                          text: AppStrings.confirm,
                          backgroundColor: AppColors.c003584,
                          textColor: AppColors.cFFFFFF,
                          onPressed: () {
                            ref
                                .read(fundsProvider.notifier)
                                .unsubscribeFromFund(widget.fund);
                            context.pop();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Visibility(
          visible: state.loading,
          child: const Center(child: AppLoading()),
        ),
      ],
    );
  }
}
