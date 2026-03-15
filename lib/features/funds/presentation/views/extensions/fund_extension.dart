import 'package:flutter/material.dart';

import '../../../../../config/config.dart';
import '../../../domain/domain.dart';

extension FundUI on Fund {
  String get stateText =>
      subscribed ? AppStrings.subscribed : AppStrings.notSubscribed;

  Color get stateColor =>
      subscribed ? AppColors.c1ba302 : AppColors.c636060.withAlpha(100);

  String get buttonText =>
      subscribed ? AppStrings.cancelSubscription : AppStrings.subscribeToFund;

  Color get buttonColor =>
      subscribed ? AppColors.c636060.withAlpha(100) : AppColors.c003584;
}
