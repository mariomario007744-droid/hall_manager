import 'package:hall_manager/core/utils/models/user_model.dart';

sealed class SessionState {}

class SessionChecking extends SessionState {}

class SessionAuthenticated extends SessionState {
  SessionAuthenticated(this.user);
  final UserModel user;
}

class SessionUnauthenticated extends SessionState {}