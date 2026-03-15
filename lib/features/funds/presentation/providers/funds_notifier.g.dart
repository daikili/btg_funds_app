// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'funds_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(fundsDatasource)
final fundsDatasourceProvider = FundsDatasourceProvider._();

final class FundsDatasourceProvider
    extends
        $FunctionalProvider<FundsDatasource, FundsDatasource, FundsDatasource>
    with $Provider<FundsDatasource> {
  FundsDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fundsDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fundsDatasourceHash();

  @$internal
  @override
  $ProviderElement<FundsDatasource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FundsDatasource create(Ref ref) {
    return fundsDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FundsDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FundsDatasource>(value),
    );
  }
}

String _$fundsDatasourceHash() => r'9363eec768bad01ee11a45dc58fa26ace4e4d5ef';

@ProviderFor(fundsRepository)
final fundsRepositoryProvider = FundsRepositoryProvider._();

final class FundsRepositoryProvider
    extends
        $FunctionalProvider<FundsRepository, FundsRepository, FundsRepository>
    with $Provider<FundsRepository> {
  FundsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fundsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fundsRepositoryHash();

  @$internal
  @override
  $ProviderElement<FundsRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FundsRepository create(Ref ref) {
    return fundsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FundsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FundsRepository>(value),
    );
  }
}

String _$fundsRepositoryHash() => r'f69e8abfce9a72938ae4e0b14f9ebc6238b4ea45';

@ProviderFor(FundsNotifier)
final fundsProvider = FundsNotifierProvider._();

final class FundsNotifierProvider
    extends $NotifierProvider<FundsNotifier, FundsState> {
  FundsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'fundsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$fundsNotifierHash();

  @$internal
  @override
  FundsNotifier create() => FundsNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FundsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FundsState>(value),
    );
  }
}

String _$fundsNotifierHash() => r'eba9b5859d8911d45f6c2859477b18f17dbd418b';

abstract class _$FundsNotifier extends $Notifier<FundsState> {
  FundsState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<FundsState, FundsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FundsState, FundsState>,
              FundsState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
