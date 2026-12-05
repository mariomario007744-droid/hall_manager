import 'package:flutter/material.dart';
import 'package:hall_manager/core/l10n/l10n_x.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        if (!Form.of(context).validate()) return;
      },
      child: Text(context.l10n.login),
    );
  }
}
