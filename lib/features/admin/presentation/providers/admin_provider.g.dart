// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AdminNotifier)
final adminProvider = AdminNotifierProvider._();

final class AdminNotifierProvider
    extends $NotifierProvider<AdminNotifier, AdminState> {
  AdminNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adminProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adminNotifierHash();

  @$internal
  @override
  AdminNotifier create() => AdminNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdminState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdminState>(value),
    );
  }
}

String _$adminNotifierHash() => r'98965bfec5c2fa048ba3076939943eabfc1261ba';

abstract class _$AdminNotifier extends $Notifier<AdminState> {
  AdminState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AdminState, AdminState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AdminState, AdminState>,
              AdminState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
