import 'package:hall_manager/features/overview/presentation/controller/level_device_cubit/level_device_cubit.dart';
import 'package:hall_manager/features/overview/presentation/models/level_device_state.dart';

class VentilationCubit extends LevelDeviceCubit {
  VentilationCubit()
    : super(const LevelDeviceState(isOn: true, level: 2));
}