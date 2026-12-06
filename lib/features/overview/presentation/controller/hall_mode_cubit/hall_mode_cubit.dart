import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/overview/presentation/controller/hall_mode_cubit/hall_mode_state.dart';
import 'package:hall_manager/l10n/app_localizations.dart';

class HallModeCubit extends Cubit<HallState> {
  HallModeCubit({required this.l10n}) : super(HallFixedMode(
    title: l10n.fixedMode,
    subtitle: l10n.fixedModeSubtitle,
    hint: l10n.fixedModeHint,
  ));
  final AppLocalizations l10n;
  void select() {
    state is HallFixedMode ? emit(HallDynamicMode(
      title: l10n.dynamicMode,
      subtitle: l10n.dynamicModeSubtitle,
      hint: l10n.automationHint,
    )) : emit(HallFixedMode(
      title: l10n.fixedMode,
      subtitle: l10n.fixedModeSubtitle,
      hint: l10n.fixedModeHint,
    ));
  }
}