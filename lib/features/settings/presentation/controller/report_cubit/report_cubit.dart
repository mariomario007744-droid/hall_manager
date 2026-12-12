import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/features/settings/domain/use_cases/submit_report_use_case.dart';
import 'package:hall_manager/features/settings/presentation/controller/report_cubit/report_state.dart';

class ReportCubit extends Cubit<ReportState> {
  ReportCubit(this._submit) : super(const ReportIdle());

  final SubmitReportUseCase _submit;

  Future<void> submit(String message) async {
    if (state is ReportSubmitting) return;
    emit(const ReportSubmitting());

    final result = await _submit(message);
    if (isClosed) return;

    result.fold(
      (failure) => emit(ReportFailed(failure)),
      (_) => emit(const ReportSuccess()),
    );
  }
}