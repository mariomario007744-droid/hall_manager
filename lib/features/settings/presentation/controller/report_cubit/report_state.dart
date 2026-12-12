import 'package:hall_manager/core/errors/report_failure.dart';

sealed class ReportState {
  const ReportState();
}

final class ReportIdle extends ReportState {
  const ReportIdle();
}

final class ReportSubmitting extends ReportState {
  const ReportSubmitting();
}

final class ReportSuccess extends ReportState {
  const ReportSuccess();
}

final class ReportFailed extends ReportState {
  const ReportFailed(this.failure);
  final ReportFailure failure;
}