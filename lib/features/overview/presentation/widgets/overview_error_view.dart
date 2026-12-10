import 'package:flutter/material.dart';
import 'package:hall_manager/core/errors/overview_failure.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';

class OverviewErrorView extends StatelessWidget {
  const OverviewErrorView({
    super.key,
    required this.failure,
    required this.onRetry,
  });

  final OverviewFailure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final message = failure.type == OverviewErrorType.network
        ? l10n.scheduleNetworkError
        : l10n.overviewLoadError;

    return Row(
      children: [
        Expanded(
          child: Text(
            message,
            style: Styles.fontSize12.copyWith(
              fontWeight: FontWeight.w400,
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ),
        TextButton(onPressed: onRetry, child: Text(l10n.retry)),
      ],
    );
  }
}