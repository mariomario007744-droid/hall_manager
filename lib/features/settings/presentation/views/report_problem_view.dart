import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/di/injection_container.dart';
import 'package:hall_manager/core/errors/report_failure.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/core/widgets/custom_button.dart';
import 'package:hall_manager/core/widgets/section_heading.dart';
import 'package:hall_manager/features/settings/domain/use_cases/submit_report_use_case.dart';
import 'package:hall_manager/features/settings/presentation/controller/report_cubit/report_cubit.dart';
import 'package:hall_manager/features/settings/presentation/controller/report_cubit/report_state.dart';

class ReportProblemView extends StatefulWidget {
  const ReportProblemView({super.key});

  @override
  State<ReportProblemView> createState() => _ReportProblemViewState();
}

class _ReportProblemViewState extends State<ReportProblemView> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _messageFor(BuildContext context, ReportFailure failure) {
    final l10n = context.l10n;
    return switch (failure.type) {
      ReportErrorType.empty => l10n.reportEmptyError,
      ReportErrorType.network => l10n.reportNetworkError,
      ReportErrorType.unauthenticated => l10n.reportAuthError,
      ReportErrorType.unknown => l10n.reportGenericError,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocProvider(
      create: (_) => ReportCubit(getIt<SubmitReportUseCase>()),
      child: BlocConsumer<ReportCubit, ReportState>(
        listener: (context, state) {
          final messenger = ScaffoldMessenger.of(context);
          if (state is ReportSuccess) {
            _controller.clear();
            messenger
              ..clearSnackBars()
              ..showSnackBar(SnackBar(content: Text(l10n.reportSent)));
          } else if (state is ReportFailed) {
            messenger
              ..clearSnackBars()
              ..showSnackBar(
                SnackBar(content: Text(_messageFor(context, state.failure))),
              );
          }
        },
        builder: (context, state) {
          final submitting = state is ReportSubmitting;

          return Scaffold(
            backgroundColor: context.colors.surface,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.arrow_back,
                        ),
                        onPressed: () => context.pop(),
                      ),
                      Expanded(
                        child: SectionHeading(
                          title: l10n.reportProblem, actionLabel: '',
                          ),
                      ),
                    ],
                  ),
                    const SizedBox(height: 24),
                    Text(
                      l10n.reportLabel,
                      style: Styles.fontSize14.copyWith(
                        fontWeight: FontWeight.w600,
                        color: context.colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        maxLines: null,
                        expands: true,
                        maxLength: 2000,
                        textAlignVertical: TextAlignVertical.top,
                        decoration: InputDecoration(
                          hintText: l10n.reportHint,
                          alignLabelWithHint: true,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    CustomButton(
                      onPressed: () => context
                          .read<ReportCubit>()
                          .submit(_controller.text),
                      text:context.l10n.sendReport,
                      loading: submitting,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}