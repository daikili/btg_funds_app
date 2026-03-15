import 'package:btg_funds_app/features/funds/funds.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../common/common.dart';
import '../../config/config.dart';

class ProfileView extends ConsumerStatefulWidget {
  const ProfileView({super.key});
  static const name = "/profile-view";
  @override
  ConsumerState<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends ConsumerState<ProfileView> {
  @override
  void initState() {
    super.initState();
    ref.read(fundsProvider.notifier).version();
  }

  @override
  Widget build(BuildContext context) {
    final version = ref.watch(fundsProvider).version;
    final userBalance = ref.watch(fundsProvider).userBalance;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Column(
            children: [
              //-> User Avatar
              const CircleAvatar(
                radius: 50,
                child: Icon(Icons.person, size: 50),
              ),

              //-> Data user Title
              Padding(
                padding: const EdgeInsets.only(top: 30, bottom: 30),
                child: AppText(
                  text: AppStrings.dataUser,
                  fontSize: 18,
                  fontType: WeightType.medium,
                ),
              ),
              //-> User name
              LabelValueRow(
                title: AppStrings.name,
                child: AppText(
                  text: 'Usuario prueba',
                  fontSize: 16,
                  fontType: WeightType.medium,
                ),
              ),

              //-> Type Client
              LabelValueRow(
                title: AppStrings.typeClient,
                child: AppText(
                  text: 'BTG',
                  fontSize: 16,
                  fontType: WeightType.medium,
                ),
              ),
              //-> User balance
              LabelValueRow(
                title: AppStrings.balance,
                child: AppText(
                  text: userBalance.toString(),
                  fontSize: 16,
                  currency: true,
                  fontType: WeightType.medium,
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),

          const Spacer(),
          //-> App version
          AppText(
            text: 'v$version',
            fontSize: 14,
            fontType: WeightType.regular,
          ),
        ],
      ),
    );
  }
}
