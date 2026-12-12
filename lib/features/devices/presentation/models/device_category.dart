import 'package:hall_manager/features/devices/domain/entities/live_device.dart';
import 'package:hall_manager/features/devices/presentation/models/live_device.dart';
import 'package:hall_manager/l10n/app_localizations.dart';

enum DeviceCategory {
  all,
  lighting,
  climate;

  bool matches(LiveDevice device) => switch (this) {
    DeviceCategory.all => true,
    DeviceCategory.lighting => device.category == 'Lighting',
    DeviceCategory.climate => device.category == 'Climate',
  };

  String label(AppLocalizations l10n) => switch (this) {
    DeviceCategory.all => l10n.categoryAll,
    DeviceCategory.lighting => l10n.categoryLighting,
    DeviceCategory.climate => l10n.categoryClimate,
  };
}