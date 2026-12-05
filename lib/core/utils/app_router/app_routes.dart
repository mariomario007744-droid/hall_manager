import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/utils/app_router/app_route_names.dart';
import 'package:hall_manager/features/auth/presentation/views/login_view.dart';

abstract class AppRoutes {
  static List<RouteBase> routes = [
    GoRoute(
      name: AppRouteNames.login,
      path: AppRoutePaths.login,
      builder: (context, state) => const LoginView(),
    ),
  ];
}
