import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/di/injection_container.dart';
import 'package:hall_manager/core/utils/app_router/app_route_names.dart';
import 'package:hall_manager/core/widgets/bottom_nav/main_shell.dart';
import 'package:hall_manager/features/notifications/presentation/views/notifications_view.dart';
import 'package:hall_manager/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:hall_manager/features/overview/domain/use_cases/overview_use_cases.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_control_cubit/room_control_cubit.dart';
import 'package:hall_manager/features/overview/presentation/controller/room_status_cubit/room_status_cubit.dart';
import 'package:hall_manager/features/overview/presentation/views/overview_view.dart';
import 'package:hall_manager/features/auth/presentation/views/login_view.dart';
import 'package:hall_manager/features/devices/presentation/views/devices_view.dart';
import 'package:hall_manager/features/schedule/presentation/views/schedule_view.dart';
import 'package:hall_manager/features/settings/presentation/views/report_problem_view.dart';
import 'package:hall_manager/features/settings/presentation/views/settings_view.dart';
import 'package:hall_manager/features/splash/presentation/views/splash_view.dart';

abstract class AppRoutes {
  static List<RouteBase> routes = [
    GoRoute(
      name: AppRouteNames.login,
      path: AppRoutePaths.login,
      builder: (context, state) => LoginView(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => MultiBlocProvider(
        providers: [
         BlocProvider(
        create: (_) => RoomStatusCubit(getIt<WatchRoomStatusUseCase>()),
      ),
      BlocProvider(
        create: (_) => RoomControlCubit(
          watch: getIt<WatchRoomControlUseCase>(),
          setMode: getIt<SetControlModeUseCase>(),
          setLight: getIt<SetLightLevelUseCase>(),
          setFan: getIt<SetFanLevelUseCase>(),
        ),
      ),
        ],
        child: MainShell(navigationShell: navigationShell),
      ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRouteNames.overview,
              path: AppRoutePaths.overview,
              builder: (context, state) => const OverviewView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRouteNames.devices,
              path: AppRoutePaths.devices,
              builder: (context, state) => const DevicesView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRouteNames.schedule,
              path: AppRoutePaths.schedule,
              builder: (context, state) => const ScheduleView(),
            ),
          ],
        ),
        // StatefulShellBranch(
        //   routes: [
        //     GoRoute(
        //       name: AppRouteNames.activity,
        //       path: AppRoutePaths.activity,
        //       builder: (context, state) => const ActivityView(),
        //     ),
        //   ],
        // ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              name: AppRouteNames.settings,
              path: AppRoutePaths.settings,
              builder: (context, state) => const SettingsView(),
              // routes: [
              //   GoRoute(
              //     name: AppRouteNames.accountSupport,
              //     path: 'account-support',
              //     builder: (context, state) => const AccountSupportView(),
              //   ),
              //   GoRoute(
              //     name: AppRouteNames.profile,
              //     path: 'profile',
              //     builder: (context, state) => const ProfileView(),
              //   ),
              //   GoRoute(
              //     name: AppRouteNames.editProfile,
              //     path: 'edit-profile',
              //     builder: (context, state) => const EditProfileView(),
              //   ),
              //   GoRoute(
              //     name: AppRouteNames.helpSupport,
              //     path: 'help-support',
              //     builder: (context, state) => const HelpSupportView(),
              //   ),
              // ],
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      name: AppRouteNames.splash,
      path: AppRoutePaths.splash,
      builder: (context, state) => const SplashView(),
    ),
    GoRoute(
      name: AppRouteNames.onboarding,
      path: AppRoutePaths.onboarding,
      builder: (context, state) => const OnboardingView(),
    ),
      GoRoute(
        name: AppRouteNames.notifications,
        path: AppRoutePaths.notifications,
        builder: (context, state) => const NotificationsView(),
      ),
      GoRoute(
        name: AppRouteNames.reportProblem,
        path: AppRoutePaths.reportProblem,
        builder: (context, state) => const ReportProblemView(),
      ),
  ];
}
