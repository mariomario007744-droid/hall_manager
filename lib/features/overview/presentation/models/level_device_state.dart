class LevelDeviceState {
  final bool isOn;
  final int level;

  static const int maxLevel = 3;

  const LevelDeviceState({required this.isOn, required this.level});

  LevelDeviceState copyWith({bool? isOn, int? level}) => LevelDeviceState(
    isOn: isOn ?? this.isOn,
    level: level ?? this.level,
  );
}