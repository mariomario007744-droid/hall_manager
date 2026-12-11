import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/l10n/locale_cubit.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';

Future<void> showLanguagePicker(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: context.colors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => const _LanguagePickerSheet(),
  );
}

class _LanguagePickerSheet extends StatelessWidget {
  const _LanguagePickerSheet();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
        child: BlocBuilder<LocaleCubit, Locale?>(
          builder: (context, current) {
            void pick(Locale? locale) {
              context.read<LocaleCubit>().select(locale);
              Navigator.of(context).pop();
            }

            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.chooseLanguage,
                  style: Styles.fontSize14.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: context.colors.onSurface,
                  ),
                ),
                const SizedBox(height: 12),
                _LanguageOption(
                  label: l10n.languageSystem,
                  selected: current == null,
                  onTap: () => pick(null),
                ),
                _LanguageOption(
                  label: 'English',
                  selected: current?.languageCode == 'en',
                  onTap: () => pick(const Locale('en')),
                ),
                _LanguageOption(
                  label: 'العربية',
                  selected: current?.languageCode == 'ar',
                  onTap: () => pick(const Locale('ar')),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: Styles.fontSize14.copyWith(
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  color: selected
                      ? context.colors.primary
                      : context.colors.onSurface,
                ),
              ),
            ),
            if (selected)
              Icon(Icons.check, size: 20, color: context.colors.primary),
          ],
        ),
      ),
    );
  }
}