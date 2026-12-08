import 'package:material_ui/material_ui.dart';

import 'app_extra_colors.dart';

extension ThemeX on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;

  TextTheme get text => Theme.of(this).textTheme;

  AppExtraColors get extra => Theme.of(this).extension<AppExtraColors>()!;
}