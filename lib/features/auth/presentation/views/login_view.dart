import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/utils/app_router/app_route_names.dart';
import 'package:hall_manager/core/widgets/custom_button.dart';
import 'package:hall_manager/features/auth/presentation/controller/obscure_password_cubit/obscure_password_cubit.dart';
import 'package:hall_manager/features/auth/presentation/widgets/login_form_card.dart';
import 'package:hall_manager/features/auth/presentation/widgets/login_header.dart';

class LoginView extends StatelessWidget {
   LoginView({super.key});
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => ObscurePasswordCubit(),
      child: Scaffold(
        body: SafeArea(
          child: Form(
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
                            if (!_formKey.currentState!.validate()) return;
                            context.goNamed(AppRouteNames.overview);
                          },
                          text: context.l10n.login,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
