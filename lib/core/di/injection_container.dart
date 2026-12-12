import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:get_it/get_it.dart';
import 'package:hall_manager/features/devices/domain/use_cases/watch_device_snapshot_use_case.dart';
import 'package:hall_manager/features/notifications/data/data_sources/notification_remote_data_source.dart';
import 'package:hall_manager/features/notifications/data/repos/notification_repo_impl.dart';
import 'package:hall_manager/features/notifications/domain/repos/notification_repo.dart';
import 'package:hall_manager/features/notifications/domain/use_cases/notification_use_cases.dart';
import 'package:hall_manager/features/overview/data/data_sources/overview_remote_data_source.dart';
import 'package:hall_manager/features/overview/data/repos/overview_repo_impl.dart';
import 'package:hall_manager/features/overview/domain/repos/overview_repo.dart';
import 'package:hall_manager/features/overview/domain/use_cases/overview_use_cases.dart';
import 'package:hall_manager/features/schedule/data/data_sources/schedule_remote_data_source.dart';
import 'package:hall_manager/features/schedule/data/repos/schedule_repo_impl.dart';
import 'package:hall_manager/features/schedule/domain/repos/schedule_repo.dart';
import 'package:hall_manager/features/schedule/domain/use_cases/get_halls_use_case.dart';
import 'package:hall_manager/features/schedule/domain/use_cases/get_lecture_dates_use_case.dart';
import 'package:hall_manager/features/schedule/domain/use_cases/get_lectures_use_case.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:hall_manager/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:hall_manager/features/auth/data/repos/auth_repo_impl.dart';
import 'package:hall_manager/features/auth/domain/repos/auth_repo.dart';
import 'package:hall_manager/features/auth/presentation/controller/login_cubit/login_cubit.dart';
import 'package:hall_manager/features/settings/data/data_sources/report_remote_data_source.dart';
import 'package:hall_manager/features/settings/data/repos/report_repo_impl.dart';
import 'package:hall_manager/features/settings/domain/repos/report_repo.dart';
import 'package:hall_manager/features/settings/domain/use_cases/submit_report_use_case.dart';
import 'package:hall_manager/features/splash/data/data_sources/splash_remote_data_source.dart';
import 'package:hall_manager/features/splash/data/repo/splash_repo.dart';
import 'package:hall_manager/features/splash/data/repo/splash_repo_impl.dart';
import 'package:hall_manager/features/splash/presentation/controller/session_cubit/session_cubit.dart';


final GetIt getIt = GetIt.instance;

Future<void> setupDependencies() async {
  getIt.registerLazySingleton<ScheduleRemoteDataSource>(
  () => ScheduleRemoteDataSourceImpl(FirebaseFirestore.instance),
);
getIt.registerLazySingleton<ScheduleRepo>(() => ScheduleRepoImpl(getIt()));
getIt.registerLazySingleton(() => GetHallsUseCase(getIt()));
getIt.registerLazySingleton(() => GetLecturesUseCase(getIt()));
getIt.registerLazySingleton(() => GetLectureDatesUseCase(getIt()));
getIt.registerLazySingleton<AuthRemoteDataSource>(
  () => AuthRemoteDataSourceImpl(FirebaseAuth.instance, FirebaseFirestore.instance),
);
getIt.registerLazySingleton<AuthRepo>(() => AuthRepoImpl(getIt()));

getIt.registerFactory<LoginCubit>(() => LoginCubit(authRepo: getIt<AuthRepo>(), ));



getIt.registerLazySingleton<FirebaseDatabase>(
  () => FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: 'https://smart-lecture-hall-default-rtdb.firebaseio.com',
  ),
);
getIt.registerLazySingleton<OverviewRemoteDataSource>(
  () => OverviewRemoteDataSourceImpl(getIt()),
);
getIt.registerLazySingleton<OverviewRepo>(() => OverviewRepoImpl(getIt()));
getIt.registerLazySingleton(() => WatchRoomStatusUseCase(getIt()));
getIt.registerLazySingleton(() => WatchRoomControlUseCase(getIt()));
getIt.registerLazySingleton(() => SetControlModeUseCase(getIt()));
getIt.registerLazySingleton(() => SetLightLevelUseCase(getIt()));
getIt.registerLazySingleton(() => SetFanLevelUseCase(getIt()));

 getIt.registerLazySingleton<SplashRemoteDataSource>(
  () => SplashRemoteDataSourceImpl( FirebaseAuth.instance,FirebaseFirestore.instance,),
);
  getIt.registerLazySingleton<SplashRepo>(
  () => SplashRepoImpl(getIt<SplashRemoteDataSource>()),
);
getIt.registerFactory<SessionCubit>(() => SessionCubit(splashRepo: getIt<SplashRepo>()));



getIt.registerLazySingleton<NotificationRemoteDataSource>(
  () => NotificationRemoteDataSourceImpl(
    FirebaseFirestore.instance,
    FirebaseAuth.instance,
  ),
);
getIt.registerLazySingleton<NotificationRepo>(
  () => NotificationRepoImpl(getIt()),
);
getIt.registerLazySingleton(() => WatchNotificationsUseCase(getIt()));
getIt.registerLazySingleton(() => WatchReadNotificationIdsUseCase(getIt()));
getIt.registerLazySingleton(() => MarkNotificationReadUseCase(getIt()));
getIt.registerLazySingleton(() => MarkAllNotificationsReadUseCase(getIt()));

getIt.registerLazySingleton(
  () => WatchDeviceSnapshotUseCase(getIt<WatchRoomControlUseCase>(), getIt<WatchRoomStatusUseCase>()),
);
getIt.registerLazySingleton<ReportRemoteDataSource>(
  () => ReportRemoteDataSourceImpl(FirebaseFirestore.instance, FirebaseAuth.instance),
);
getIt.registerLazySingleton<ReportRepo>(() => ReportRepoImpl(getIt()));
getIt.registerLazySingleton(() => SubmitReportUseCase(getIt()));
}
