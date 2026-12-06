class LightsState {
  final bool isOn;
  final double brightness;

  const LightsState({required this.isOn, required this.brightness});

  LightsState copyWith({bool? isOn, double? brightness}) => LightsState(
    isOn: isOn ?? this.isOn,
    brightness: brightness ?? this.brightness,
  );
}