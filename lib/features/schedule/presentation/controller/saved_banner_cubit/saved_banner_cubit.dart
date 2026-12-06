import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/schedule/presentation/models/lecture.dart';

class SavedBannerCubit extends Cubit<Lecture?> {
  SavedBannerCubit() : super(null);

  void show(Lecture lecture) => emit(lecture);

  void hide() => emit(null);
}