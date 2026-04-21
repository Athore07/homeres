// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ServiceNotifier)
final serviceProvider = ServiceNotifierProvider._();

final class ServiceNotifierProvider
    extends $NotifierProvider<ServiceNotifier, ServiceState> {
  ServiceNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serviceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serviceNotifierHash();

  @$internal
  @override
  ServiceNotifier create() => ServiceNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServiceState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServiceState>(value),
    );
  }
}

String _$serviceNotifierHash() => r'fbe3980339aa2870994a1598eb79971b2a672ae7';

abstract class _$ServiceNotifier extends $Notifier<ServiceState> {
  ServiceState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<ServiceState, ServiceState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ServiceState, ServiceState>,
              ServiceState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
