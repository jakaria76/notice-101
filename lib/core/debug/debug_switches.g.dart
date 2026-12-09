// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_switches.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DebugSwitchesController)
final debugSwitchesControllerProvider = DebugSwitchesControllerProvider._();

final class DebugSwitchesControllerProvider
    extends $NotifierProvider<DebugSwitchesController, DebugSwitches> {
  DebugSwitchesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugSwitchesControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugSwitchesControllerHash();

  @$internal
  @override
  DebugSwitchesController create() => DebugSwitchesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugSwitches value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugSwitches>(value),
    );
  }
}

String _$debugSwitchesControllerHash() =>
    r'47c9851c79952c98d7051929dd4e357bbf12aa97';

abstract class _$DebugSwitchesController extends $Notifier<DebugSwitches> {
  DebugSwitches build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DebugSwitches, DebugSwitches>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugSwitches, DebugSwitches>,
              DebugSwitches,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
