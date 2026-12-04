import 'package:flutter/material.dart';
import 'package:hall_manager/core/theme/app_theme.dart';
import 'package:hall_manager/core/utils/app_router/app_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: AppTheme.light,
      routerConfig: AppRouter.router,
    );
  }
}