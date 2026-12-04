class Validations {
  static const int passwordMinLength = 12;

  static String? validationEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email cannot be empty';
    }
    if (!value.contains('@')) {
      return 'Email must contain @';
    }
    if (!value.trim().toLowerCase().endsWith('.com')) {
      return 'Email must end with .com';
    }
    return null;
  }

  static String? validationPassword(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Password cannot be empty';
    }
    if (value.length < passwordMinLength) {
      return 'Password must be at least $passwordMinLength characters long';
    }
    return null;
  }
}