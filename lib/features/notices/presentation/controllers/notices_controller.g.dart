// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Owns the list of notices and every change to their read state.
///
/// Read changes are optimistic: the UI flips first, the save runs after, and
/// only the notices touched by a failed save are flipped back.

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

/// Owns the list of notices and every change to their read state.
///
/// Read changes are optimistic: the UI flips first, the save runs after, and
/// only the notices touched by a failed save are flipped back.
final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, List<Notice>> {
  /// Owns the list of notices and every change to their read state.
  ///
  /// Read changes are optimistic: the UI flips first, the save runs after, and
  /// only the notices touched by a failed save are flipped back.
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'bc3be5205fab404632b4a646497737ba67ef6332';

/// Owns the list of notices and every change to their read state.
///
/// Read changes are optimistic: the UI flips first, the save runs after, and
/// only the notices touched by a failed save are flipped back.

abstract class _$NoticesController extends $AsyncNotifier<List<Notice>> {
  FutureOr<List<Notice>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Notice>>, List<Notice>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Notice>>, List<Notice>>,
              AsyncValue<List<Notice>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
