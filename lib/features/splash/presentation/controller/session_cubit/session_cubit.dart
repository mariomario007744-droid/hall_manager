import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/splash/data/repo/splash_repo.dart';
import 'package:hall_manager/features/splash/presentation/controller/session_cubit/session_state.dart';

class SessionCubit extends Cubit<SessionState> {
  SessionCubit({required this.splashRepo}) : super(SessionChecking());
  final SplashRepo splashRepo;


  Future<void> checkSession() async {
    emit(SessionChecking());
    final result = await splashRepo.getCurrentUser();
    result.fold(
      (_) => emit(SessionUnauthenticated()),
      (user) => user != null
          ? emit(SessionAuthenticated(user))
          : emit(SessionUnauthenticated()),
    );
  }
}