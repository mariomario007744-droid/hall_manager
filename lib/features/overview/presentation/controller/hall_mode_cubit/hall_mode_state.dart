sealed class HallModeState {
  const HallModeState();
}

final class HallModeLoading extends HallModeState {
  const HallModeLoading();
}

final class HallFixedMode extends HallModeState {
  const HallFixedMode();
}

final class HallDynamicMode extends HallModeState {
  const HallDynamicMode();
}