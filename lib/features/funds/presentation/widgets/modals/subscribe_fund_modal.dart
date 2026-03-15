import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../../common/common.dart';
import '../../../../../config/config.dart';
import '../../../domain/domain.dart';
import '../../providers/funds_notifier.dart';

class SubscribeFundModal extends ConsumerStatefulWidget {
  final Fund fund;
  const SubscribeFundModal({super.key, required this.fund});
  @override
  ConsumerState<SubscribeFundModal> createState() => _SubscribeFundModalState();
}

class _SubscribeFundModalState extends ConsumerState<SubscribeFundModal> {
  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(fundsProvider.notifier);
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
                      //-> Fund name
                      AppText(
                        text: widget.fund.name ?? '',
                        fontSize: 16,
                        fontType: WeightType.bold,
                      ),
                      const SizedBox(height: 10),

                      //-> Notification method
                      const AppText(
                        text: AppStrings.notificationMethod,
                        fontSize: 16,
                        fontType: WeightType.regular,
                      ),
                      const SizedBox(height: 10),
                      RadioGroup<NotificationType>(
                        groupValue: state.notificationType,
                        onChanged: (NotificationType? value) {
                          provider.setNotificationType(value!);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: <Widget>[
                            //-> Email
                            Row(
                              children: [
                                Radio<NotificationType>(
                                  value: NotificationType.email,
                                ),
                                AppText(
                                  text: AppStrings.email,
                                  fontSize: 14,
                                  fontType: WeightType.regular,
                                ),
                              ],
                            ),
                            //-> SMS
                            Row(
                              children: [
                                Radio<NotificationType>(
                                  value: NotificationType.sms,
                                ),
                                AppText(
                                  text: AppStrings.sms,
                                  fontSize: 14,
                                  fontType: WeightType.regular,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      //Cancel
                      Expanded(
                        child: AppButton(
                          onPressed: () {
                            provider.setNotificationType(NotificationType.none);
                            context.pop();
                          },
                          text: AppStrings.cancel,
                          backgroundColor: AppColors.c636060.withAlpha(150),
                          textColor: AppColors.cFFFFFF,
                        ),
                      ),
                      const SizedBox(width: 8),
                      //Subscribe
                      Expanded(
                        child: AppButton(
                          onPressed: () {
                            provider.validateNotificationType(
                              context,
                              widget.fund,
                            );
                          },
                          text: AppStrings.confirm,
                          backgroundColor: AppColors.c003584,
                          textColor: AppColors.cFFFFFF,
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
