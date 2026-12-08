import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/theme/theme_x.dart';
import 'package:hall_manager/core/utils/text_style.dart';
import 'package:hall_manager/core/utils/validations.dart';
import 'package:hall_manager/features/auth/presentation/controller/obscure_password_cubit/obscure_password_cubit.dart';

class PasswordField extends StatelessWidget {
  const PasswordField({super.key, required this.controller});
  final TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ObscurePasswordCubit, bool>(
      builder: (context, obscure) {
        return TextFormField(
          controller: controller,
          obscureText: obscure,
          textInputAction: TextInputAction.done,
          validator: (v) => Validations.password(value: v, l10n: context.l10n),
          decoration: InputDecoration(
            hintText: '••••••••••••',
            suffixIcon: TextButton(
              onPressed: context.read<ObscurePasswordCubit>().toggle,
              child: Text(
                obscure ? context.l10n.show : context.l10n.hide,
                style: Styles.fontSize12.copyWith(
                  color: context.colors.primary,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}