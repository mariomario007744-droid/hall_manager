import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/features/schedule/presentation/controller/saved_banner_cubit/saved_banner_cubit.dart';
import 'package:hall_manager/features/schedule/presentation/models/lecture.dart';

class LectureSavedBanner extends StatelessWidget {
  const LectureSavedBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SavedBannerCubit, Lecture?>(
      builder: (context, lecture) {
        if (lecture == null) return const SizedBox.shrink();

        return Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: context.extra.successBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: context.extra.successAccent.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.check, size: 18, color: context.extra.success),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.lectureAddedTitle,
                        style: Styles.fontSize14.copyWith(
                          fontWeight: FontWeight.w600,
                          color: context.colors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        context.l10n.lectureSavedFor(
                          lecture.title,
                          lecture.startLabel,
                        ),
                        style: Styles.fontSize12.copyWith(
                          fontWeight: FontWeight.w400,
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}