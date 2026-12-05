import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/widgets/custom_button.dart';
import 'package:hall_manager/features/auth/presentation/controller/obscure_password_cubit/obscure_password_cubit.dart';
import 'package:hall_manager/features/auth/presentation/widgets/login_form_card.dart';
import 'package:hall_manager/features/auth/presentation/widgets/login_header.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => ObscurePasswordCubit(),
      child: Scaffold(
        body: SafeArea(
          child: Form(
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        LoginHeader(),
                        SizedBox(height: 24),
                        LoginFormCard(),
                        Spacer(),
                        SizedBox(height: 24),
                        CustomButton(),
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
