import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/features/onboarding/presentation/controller/onboarding_cubit/onboarding_cubit.dart';
import 'package:hall_manager/features/onboarding/presentation/models/onboarding_page_model.dart';
import 'package:hall_manager/features/onboarding/presentation/widgets/onboarding_footer.dart';
import 'package:hall_manager/features/onboarding/presentation/widgets/onboarding_page_item.dart';
import 'package:hall_manager/features/onboarding/presentation/widgets/onboarding_top_bar.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = OnboardingPageModel.pages(context.l10n);

    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              children: [
                const OnboardingTopBar(),
                const SizedBox(height: 24),
                Expanded(
                  child: Builder(
                    builder: (context) => PageView.builder(
                      controller: context
                          .read<OnboardingCubit>()
                          .pageController,
                      onPageChanged: context
                          .read<OnboardingCubit>()
                          .onPageChanged,
                      itemCount: pages.length,
                      itemBuilder: (_, i) =>
                          OnboardingPageItem(page: pages[i], number: i + 1),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const OnboardingFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
