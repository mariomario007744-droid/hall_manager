import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:hall_manager/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:hall_manager/features/auth/data/repos/auth_repo_impl.dart';
import 'package:hall_manager/features/auth/domain/repos/auth_repo.dart';
import 'package:hall_manager/features/auth/presentation/controller/login_cubit/login_cubit.dart';


final GetIt getIt = GetIt.instance;

Future<void> setupDependencies() async {
getIt.registerLazySingleton<AuthRemoteDataSource>(
  () => AuthRemoteDataSourceImpl(FirebaseAuth.instance, FirebaseFirestore.instance),
);
getIt.registerLazySingleton<AuthRepo>(() => AuthRepoImpl(getIt()));

getIt.registerFactory<LoginCubit>(() => LoginCubit(authRepo: getIt<AuthRepo>(), ));

}
