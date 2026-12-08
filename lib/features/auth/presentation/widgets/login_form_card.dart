import 'package:material_ui/material_ui.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';
import 'package:hall_manager/core/widgets/custom_text_form_field.dart';
import 'package:hall_manager/core/widgets/labeled_field.dart';
import 'package:hall_manager/features/auth/presentation/widgets/password_field.dart';

class LoginFormCard extends StatelessWidget {
  const LoginFormCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: Theme.of(context).colorScheme.outline),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LabeledField(label: context.l10n.emailAddress),
            const CustomTextFormField(),
            const SizedBox(height: 16),
            LabeledField(label: context.l10n.password),
            const SizedBox(height: 16),
            const PasswordField(),
          ],
        ),
      ),
    );
  }
}
