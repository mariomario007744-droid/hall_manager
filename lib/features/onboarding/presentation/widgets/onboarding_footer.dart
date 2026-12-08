import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/utils/app_router/app_route_names.dart';
import 'package:hall_manager/core/widgets/page_dots.dart';
import 'package:hall_manager/features/onboarding/presentation/controller/onboarding_cubit/onboarding_cubit.dart';

class OnboardingFooter extends StatelessWidget {
  const OnboardingFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, int>(
      builder: (context, index) {
        final cubit = context.read<OnboardingCubit>();
        final isLast = cubit.isLast;

        return Column(
          children: [
            PageDots(count: OnboardingCubit.pageCount, index: index),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => isLast
                  ? context.goNamed(AppRouteNames.login)
                  : cubit.next(),
              child: Text(isLast ? context.l10n.getStarted : context.l10n.next),
            ),
          ],
        );
      },
    );
  }
}