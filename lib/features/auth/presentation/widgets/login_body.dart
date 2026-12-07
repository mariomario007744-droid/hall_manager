import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/widgets/custom_button.dart';
import 'package:hall_manager/features/auth/presentation/controller/login_cubit/login_cubit.dart';
import 'package:hall_manager/features/auth/presentation/widgets/login_form_card.dart';
import 'package:hall_manager/features/auth/presentation/widgets/login_header.dart';

class LoginBody extends StatelessWidget {
  const LoginBody({
    super.key,
    required this._formKey,
  });

  final GlobalKey<FormState> _formKey;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LoginHeader(),
                  const SizedBox(height: 24),
                  const LoginFormCard(),
                  const Spacer(),
                  const SizedBox(height: 24),
                  CustomButton(
                    onPressed: () {
                      if (!(_formKey.currentState?.validate() ??
                          false)) {
                        return;
                      }
                      context.read<LoginCubit>().login();
                    },
                    text: context.l10n.login,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
