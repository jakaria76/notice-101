import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_switches.freezed.dart';
part 'debug_switches.g.dart';

/// One-shot switches that make the mock API misbehave on purpose, so the
/// error state and the save rollback can be demoed. There are no random
/// errors anywhere: a failure happens only when one of these is armed.
@freezed
abstract class DebugSwitches with _$DebugSwitches {
  const factory DebugSwitches({
    @Default(false) bool failNextLoad,
    @Default(false) bool failNextSave,
    @Default(false) bool emptyNextLoad,
  }) = _DebugSwitches;
}

@Riverpod(keepAlive: true)
class DebugSwitchesController extends _$DebugSwitchesController {
  @override
  DebugSwitches build() => const DebugSwitches();

  void setFailNextLoad(bool value) =>
      state = state.copyWith(failNextLoad: value);

  void setFailNextSave(bool value) =>
      state = state.copyWith(failNextSave: value);

  void setEmptyNextLoad(bool value) =>
      state = state.copyWith(emptyNextLoad: value);

  /// Returns true at most once per arming, then disarms the switch.
  bool takeFailNextLoad() {
    if (!state.failNextLoad) return false;
    state = state.copyWith(failNextLoad: false);
    return true;
  }

  bool takeFailNextSave() {
    if (!state.failNextSave) return false;
    state = state.copyWith(failNextSave: false);
    return true;
  }

  bool takeEmptyNextLoad() {
    if (!state.emptyNextLoad) return false;
    state = state.copyWith(emptyNextLoad: false);
    return true;
  }
}
