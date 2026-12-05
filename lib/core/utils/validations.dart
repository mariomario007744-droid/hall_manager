import 'package:hall_manager/l10n/app_localizations.dart';

class Validations {
  Validations._();

  static const int passwordMinLength = 12;

  static String? email({required String? value, required AppLocalizations l10n}) {
    if (value == null || value.trim().isEmpty) {
      return l10n.emailEmpty;
    }
    if (!value.contains('@')) {
      return l10n.emailMissingAt;
    }
    if (!value.trim().toLowerCase().endsWith('.com')) {
      return l10n.emailMustEndWithCom;
    }
    return null;
  }

  static String? password({required String? value, required AppLocalizations l10n}) {
    if (value == null || value.trim().isEmpty) {
      return l10n.passwordEmpty;
    }
    if (value.length < passwordMinLength) {
      return l10n.passwordTooShort(passwordMinLength);
    }
    return null;
  }
}