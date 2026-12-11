import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hall_manager/core/di/injection_container.dart';
import 'package:hall_manager/core/l10n/locale_cubit.dart';
import 'package:hall_manager/core/theme/app_theme.dart';
import 'package:hall_manager/core/theme/theme_cubit.dart';
import 'package:hall_manager/core/utils/app_router/app_router.dart';
import 'package:hall_manager/features/notifications/domain/use_cases/notification_use_cases.dart';
import 'package:hall_manager/features/notifications/presentation/controller/notification_feed_cubit/notification_feed_cubit.dart';
import 'package:hall_manager/features/splash/data/repo/splash_repo.dart';
import 'package:hall_manager/features/splash/presentation/controller/session_cubit/session_cubit.dart';
import 'package:hall_manager/firebase_options.dart';
import 'package:hall_manager/l10n/app_localizations.dart';

@pragma('vm:entry-point')
Future<void> _onBackgroundMessage(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(_onBackgroundMessage);
  await FirebaseMessaging.instance.requestPermission();
  await FirebaseMessaging.instance.subscribeToTopic('all_users');
  await setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LocaleCubit()),
        BlocProvider(create: (context) => ThemeCubit()),
        BlocProvider(
          create: (context) =>
              SessionCubit(splashRepo: getIt<SplashRepo>())..checkSession(),
        ),
        BlocProvider(
          create: (_) => NotificationFeedCubit(
            watchFeed: getIt<WatchNotificationsUseCase>(),
            watchReads: getIt<WatchReadNotificationIdsUseCase>(),
            setRead: getIt<MarkNotificationReadUseCase>(),
            setAllRead: getIt<MarkAllNotificationsReadUseCase>(),
          ),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, state) {
          return BlocBuilder<LocaleCubit, Locale?>(
            builder: (context, locale) {
              return MaterialApp.router(
                debugShowCheckedModeBanner: false,
                darkTheme: AppTheme.dark,
                themeMode: state,
                theme: AppTheme.light,
                locale: locale,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: AppLocalizations.supportedLocales,
                routerConfig: AppRouter.router,
              );
            },
          );
        },
      ),
    );
  }
}
