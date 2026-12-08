import 'package:hall_manager/features/overview/presentation/controller/level_device_cubit/level_device_cubit.dart';
import 'package:hall_manager/features/overview/presentation/models/level_device_state.dart';

class LightsCubit extends LevelDeviceCubit {
  LightsCubit()
    : super(const LevelDeviceState(isOn: true, level: 3));
}