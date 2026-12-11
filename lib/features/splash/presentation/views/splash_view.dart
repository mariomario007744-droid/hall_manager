import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/utils/app_router/app_route_names.dart';
import 'package:hall_manager/features/splash/presentation/controller/session_cubit/session_cubit.dart';
import 'package:hall_manager/features/splash/presentation/controller/session_cubit/session_state.dart';
import 'package:hall_manager/features/splash/presentation/controller/splash_cubit/splash_cubit.dart';
import 'package:hall_manager/features/splash/presentation/widgets/splash_content.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit()..start(),
      child: MultiBlocListener(
        listeners: [
          BlocListener<SessionCubit, SessionState>(
          listener: (context, state) {
            if (state is SessionAuthenticated) {
              context.goNamed(AppRouteNames.overview); // غيّر الاسم لاسم مسار الرئيسية عندك
            } else if (state is SessionUnauthenticated) {
              context.goNamed(AppRouteNames.onboarding);
            }
          },
        ),
        BlocListener<SplashCubit, bool>(
          listenWhen: (_, done) => done,
          listener: (context, done) {
            if (!done) return;
            final sessionState = context.read<SessionCubit>().state;
            if (sessionState is SessionAuthenticated) {
              context.goNamed(AppRouteNames.overview);
            } else if (sessionState is SessionUnauthenticated) {
              context.goNamed(AppRouteNames.onboarding);
            }
          },
        ),
        ],
        child: const Scaffold(body: SafeArea(child: SplashContent())),
      ),
    );
  }
}
