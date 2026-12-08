// controller/manual_controls_cubit.dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/overview/presentation/models/quick_control_item.dart';

class ManualControlsCubit extends Cubit<List<QuickControlItem>> {
  ManualControlsCubit()
    : super(const [
        QuickControlItem(
          id: 'ventilation',
          icon: Icons.air,
          title: 'Ventilation',
          subtitle: 'Fan speed · level 2',
          isOn: true,
        ),
        QuickControlItem(
          id: 'projector',
          icon: Icons.videocam_outlined,
          title: 'Projector',
          subtitle: 'Powered off',
          isOn: false,
        ),
        QuickControlItem(
          id: 'door',
          icon: Icons.lock_outline,
          title: 'Door lock',
          subtitle: 'Secured',
          isOn: true,
        ),
      ]);

  void toggle(String id) => emit([
    for (final item in state)
      if (item.id == id) item.copyWith(isOn: !item.isOn) else item,
  ]);
}