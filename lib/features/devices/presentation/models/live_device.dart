import 'package:flutter/material.dart';
import 'package:hall_manager/features/devices/domain/entities/live_device.dart';
import 'package:hall_manager/l10n/app_localizations.dart';

extension LiveDeviceUi on LiveDevice {
  String get category => switch (this) {
    LiveDevice.light => 'Lighting',
    LiveDevice.fan => 'Climate',
  };

  String get code => switch (this) {
    LiveDevice.light => 'LGT-A204-01',
    LiveDevice.fan => 'VNT-A204-01',
  };

  IconData get icon => switch (this) {
    LiveDevice.light => Icons.lightbulb_rounded,
    LiveDevice.fan => Icons.toys_outlined,
  };

  String title(AppLocalizations l10n) => switch (this) {
    LiveDevice.light => l10n.mainLights,
    LiveDevice.fan => l10n.ventilation,
  };
}