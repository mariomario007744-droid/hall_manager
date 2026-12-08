import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:hall_manager/features/schedule/data/data_sources/schedule_remote_data_source.dart';
import 'package:hall_manager/features/schedule/data/repos/schedule_repo_impl.dart';
import 'package:hall_manager/features/schedule/domain/repos/schedule_repo.dart';
import 'package:hall_manager/features/schedule/domain/use_cases/get_halls_use_case.dart';
import 'package:hall_manager/features/schedule/domain/use_cases/get_lecture_dates_use_case.dart';
import 'package:hall_manager/features/schedule/domain/use_cases/get_lectures_use_case.dart';


final GetIt getIt = GetIt.instance;

Future<void> setupDependencies() async {
  getIt.registerLazySingleton<ScheduleRemoteDataSource>(
  () => ScheduleRemoteDataSourceImpl(FirebaseFirestore.instance),
);
getIt.registerLazySingleton<ScheduleRepo>(() => ScheduleRepoImpl(getIt()));
getIt.registerLazySingleton(() => GetHallsUseCase(getIt()));
getIt.registerLazySingleton(() => GetLecturesUseCase(getIt()));
getIt.registerLazySingleton(() => GetLectureDatesUseCase(getIt()));
}
