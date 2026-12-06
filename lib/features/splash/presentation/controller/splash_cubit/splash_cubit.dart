import 'package:flutter_bloc/flutter_bloc.dart';

class SplashCubit extends Cubit<bool> {
  SplashCubit() : super(false);

  Future<void> start() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!isClosed) emit(true);
  }
}