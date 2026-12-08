import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/widgets/bottom_nav/nav_bar_item.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final items = [
      (Icons.home_outlined, l10n.navOverview),
      (Icons.desktop_windows_outlined, l10n.navDevices),
      (Icons.calendar_month_outlined, l10n.navSchedule),
      (Icons.monitor_heart_outlined, l10n.navActivity),
      (Icons.settings_outlined, l10n.navSettings),
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border(top: BorderSide(color: context.colors.outline)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                NavBarItem(
                  icon: items[i].$1,
                  label: items[i].$2,
                  selected: i == currentIndex,
                  onTap: () => onTap(i),
                ),
            ],
          ),
        ),
      ),
    );
  }
}