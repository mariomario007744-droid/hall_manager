// controller/onboarding_cubit.dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingCubit extends Cubit<int> {
  OnboardingCubit() : super(0);

  static const int pageCount = 3;

  final PageController pageController = PageController();

  bool get isLast => state == pageCount - 1;

  void onPageChanged(int index) => emit(index);

  void next() => pageController.nextPage(
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}