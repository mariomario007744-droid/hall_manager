import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/utils/app_router/app_route_names.dart';
import 'package:hall_manager/features/splash/presentation/controller/splash_cubit/splash_cubit.dart';
import 'package:hall_manager/features/splash/presentation/widgets/splash_content.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit()..start(),
      child: BlocListener<SplashCubit, bool>(
        listenWhen: (_, done) => done,
        listener: (context, _) => context.goNamed(AppRouteNames.onboarding),
        child: const Scaffold(body: SafeArea(child: SplashContent())),
      ),
    );
  }
}