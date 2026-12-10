import 'package:flutter/material.dart';
import 'package:hall_manager/core/errors/schedule_failure.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';

class ScheduleErrorView extends StatelessWidget {
  const ScheduleErrorView({
    super.key,
    required this.failure,
    required this.onRetry,
  });

  final ScheduleFailure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final message = failure.type == ScheduleErrorType.network
        ? l10n.scheduleNetworkError
        : l10n.scheduleGenericError;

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