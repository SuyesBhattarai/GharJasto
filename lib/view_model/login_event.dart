abstract class LoginEvent {
  const LoginEvent();
}

class LoginRoleChanged extends LoginEvent {
  const LoginRoleChanged(this.role);

  final String role;
}

class LoginSubmitted extends LoginEvent {
  const LoginSubmitted({required this.email, required this.password});

  final String email;
  final String password;
}