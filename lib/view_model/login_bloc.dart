import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState()) {
    on<LoginRoleChanged>(_onRoleChanged);
    on<LoginSubmitted>(_onSubmitted);
  }

  void _onRoleChanged(LoginRoleChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(role: event.role, status: LoginStatus.initial));
  }

  void _onSubmitted(LoginSubmitted event, Emitter<LoginState> emit) {
    final String error = _validate(event.email.trim(), event.password);
    if (error.isNotEmpty) {
      emit(state.copyWith(status: LoginStatus.failure, message: error));
    } else {
      emit(state.copyWith(status: LoginStatus.success, message: ''));
    }
  }

  String _validate(String email, String password) {
    if (email.isEmpty || password.isEmpty) {
      return 'Please fill in all fields';
    } else if (!email.contains('@')) {
      return 'Email must contain @';
    } else if (password.length < 8) {
      return 'Password must be at least 8 characters';
    }
    return '';
  }
}