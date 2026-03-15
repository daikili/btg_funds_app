part of 'funds_notifier.dart';

class FundsState extends Equatable {
  final FundsStatus status;
  final List<Fund> funds;
  final bool loading;
  final List<FundTransaction> transactions;
  final double userBalance;
  final String version;
  final NotificationType? notificationType;

  const FundsState({
    this.status = FundsStatus.initial,
    this.funds = const [],
    this.loading = false,
    this.transactions = const [],
    this.userBalance = 500000,
    this.version = '',
    this.notificationType = NotificationType.none,
  });

  FundsState copyWith({
    FundsStatus? status,
    List<Fund>? funds,
    bool? loading,
    List<FundTransaction>? transactions,
    double? userBalance,
    String? version,
    NotificationType? notificationType,
  }) {
    return FundsState(
      status: status ?? this.status,
      funds: funds ?? this.funds,
      loading: loading ?? this.loading,
      transactions: transactions ?? this.transactions,
      userBalance: userBalance ?? this.userBalance,
      version: version ?? this.version,
      notificationType: notificationType ?? this.notificationType,
    );
  }

  factory FundsState.initial() => const FundsState();

  @override
  List<Object?> get props => [
    status,
    funds,
    loading,
    transactions,
    userBalance,
    version,
    notificationType,
  ];
}
