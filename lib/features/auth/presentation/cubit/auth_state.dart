
abstract class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthLoggedOut extends AuthState {
  final String message;
  const AuthLoggedOut({this.message = 'Logged out successfully'});
}

class AuthError extends AuthState {
  final String message;
  const AuthError(this.message);
}
