import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hall_manager/core/di/injection_container.dart';
import 'package:hall_manager/core/utils/app_router/app_route_names.dart';
import 'package:hall_manager/features/auth/presentation/controller/login_cubit/login_cubit.dart';
import 'package:hall_manager/features/auth/presentation/controller/login_cubit/login_state.dart';
import 'package:hall_manager/features/auth/presentation/controller/obscure_password_cubit/obscure_password_cubit.dart';
import 'package:hall_manager/features/auth/presentation/widgets/login_body.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ObscurePasswordCubit()),
        BlocProvider(create: (context) => getIt<LoginCubit>()),
      ],
      child: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }else if (state is LoginSuccess) {
            context.goNamed(AppRouteNames.overview);
          }
        },
        child: Scaffold(
          body: SafeArea(
            child: LoginBody(formKey: _formKey),
          ),
        ),
      ),
    );
  }
}

