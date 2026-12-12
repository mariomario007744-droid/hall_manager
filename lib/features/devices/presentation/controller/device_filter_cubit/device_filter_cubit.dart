import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/devices/presentation/models/device_category.dart';

class DeviceFilterCubit extends Cubit<DeviceCategory> {
  DeviceFilterCubit() : super(DeviceCategory.all);

  void select(DeviceCategory category) => emit(category);
}