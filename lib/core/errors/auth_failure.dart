enum AuthErrorType {
  invalidCredentials,
  emailInUse,
  weakPassword,
  invalidEmail,
  userDisabled,
  userNotFound,
  tooManyRequests,
  network,
  profileMissing,
  unknown,
}

class AuthFailure {
  final AuthErrorType type;

  const AuthFailure(this.type);

  factory AuthFailure.fromCode(String code) => switch (code) {
    'invalid-credential' ||
    'wrong-password' ||
    'invalid-login-credentials' => const AuthFailure(AuthErrorType.invalidCredentials),
    'user-not-found' => const AuthFailure(AuthErrorType.userNotFound),
    'email-already-in-use' => const AuthFailure(AuthErrorType.emailInUse),
    'weak-password' => const AuthFailure(AuthErrorType.weakPassword),
    'invalid-email' => const AuthFailure(AuthErrorType.invalidEmail),
    'user-disabled' => const AuthFailure(AuthErrorType.userDisabled),
    'too-many-requests' => const AuthFailure(AuthErrorType.tooManyRequests),
    'network-request-failed' => const AuthFailure(AuthErrorType.network),
    _ => const AuthFailure(AuthErrorType.unknown),
  };
}