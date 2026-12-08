import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/schedule/presentation/controller/selected_date_cubit/selected_date_cubit.dart';
import 'package:intl/intl.dart';

class MonthHeader extends StatelessWidget {
  const MonthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();

    return BlocBuilder<SelectedDateCubit, DateTime>(
      builder: (context, date) {
        return Row(
          children: [
            Expanded(
              child: Text(
                DateFormat.yMMMM(locale).format(date),
                style: Styles.fontSize24.copyWith(
                  fontSize: 20,
                  color: context.colors.onSurface,
                ),
              ),
            ),
            IconButton(
              onPressed: context.read<SelectedDateCubit>().previousWeek,
              icon: Icon(
                Icons.chevron_left,
                color: context.extra.textHint,
              ),
            ),
            IconButton(
              onPressed: context.read<SelectedDateCubit>().nextWeek,
              icon: Icon(Icons.chevron_right, color: context.colors.primary),
            ),
          ],
        );
      },
    );
  }
}