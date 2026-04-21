// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CustomerNotifier)
final customerProvider = CustomerNotifierProvider._();

final class CustomerNotifierProvider
    extends $NotifierProvider<CustomerNotifier, CustomerState> {
  CustomerNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'customerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$customerNotifierHash();

  @$internal
  @override
  CustomerNotifier create() => CustomerNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CustomerState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CustomerState>(value),
    );
  }
}

String _$customerNotifierHash() => r'010b167581b05101806c02a0fef03fbb631b382b';

abstract class _$CustomerNotifier extends $Notifier<CustomerState> {
  CustomerState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<CustomerState, CustomerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CustomerState, CustomerState>,
              CustomerState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
