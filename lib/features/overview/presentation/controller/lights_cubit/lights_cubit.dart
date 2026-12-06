import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/overview/presentation/models/lights_state.dart';

class LightsCubit extends Cubit<LightsState> {
  LightsCubit() : super(const LightsState(isOn: true, brightness: 68));

  void toggle() => emit(state.copyWith(isOn: !state.isOn));

  void setBrightness(double value) => emit(state.copyWith(brightness: value));
}