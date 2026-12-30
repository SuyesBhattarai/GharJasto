enum LoginStatus { initial, failure, success }

class LoginState {
  const LoginState({
    this.role = 'Guest',
    this.status = LoginStatus.initial,
    this.message = '',
  });

  final String role;
  final LoginStatus status;
  final String message;

  LoginState copyWith({String? role, LoginStatus? status, String? message}) {
    return LoginState(
      role: role ?? this.role,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }
}