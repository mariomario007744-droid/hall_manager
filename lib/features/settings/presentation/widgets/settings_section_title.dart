import 'package:flutter/material.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';

class SettingsSectionTitle extends StatelessWidget {
  const SettingsSectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Styles.fontSize14.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: context.colors.onSurface,
      ),
    );
  }
}