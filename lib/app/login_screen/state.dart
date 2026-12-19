enum LoginStatus { initial, loading, success, error }

class LoginState {
  const LoginState({
    this.status = LoginStatus.initial,
    this.obscurePassword = true,
    this.token,
    this.username = '',
    this.errorMessage,
  });

  final LoginStatus status;
  final bool obscurePassword;
  final String? token;
  final String username;
  final String? errorMessage;

  bool get isLoading => status == LoginStatus.loading;
  bool get isSuccess => status == LoginStatus.success;
  bool get hasError => status == LoginStatus.error;

  LoginState copyWith({
    LoginStatus? status,
    bool? obscurePassword,
    String? token,
    String? username,
    String? errorMessage,
    bool clearError = false,
  }) {
    return LoginState(
      status: status ?? this.status,
      obscurePassword: obscurePassword ?? this.obscurePassword,
      token: token ?? this.token,
      username: username ?? this.username,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
