import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../provider/dio_client.dart';
import 'service.dart';
import 'state.dart';

export 'service.dart';
export 'state.dart';

part 'provider.g.dart';

@riverpod
LoginService loginService(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  return LoginService(dio);
}

@riverpod
class LoginController extends _$LoginController {
  @override
  LoginState build() {
    return const LoginState();
  }

  void togglePasswordVisibility() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }

  void clearError() {
    if (state.status == LoginStatus.error || state.errorMessage != null) {
      state = state.copyWith(status: LoginStatus.initial, clearError: true);
    }
  }

  /// Demo sign-in: accepts any input (e.g., 111111 / 111111) or empty fields.
  Future<bool> demoLogin({
    required String username,
    required String password,
  }) async {
    state = state.copyWith(status: LoginStatus.loading, clearError: true);

    try {
      final token = await ref.read(loginServiceProvider).demoLogin(
            username: username,
            password: password,
          );
      if (!ref.mounted) return false;
      final resolvedUser =
          username.trim().isEmpty ? 'Guest Shopper' : username.trim();
      state = state.copyWith(
        status: LoginStatus.success,
        token: token,
        username: resolvedUser,
        clearError: true,
      );
      return true;
    } catch (_) {
      if (!ref.mounted) return false;
      state = state.copyWith(
        status: LoginStatus.error,
        errorMessage: 'Unable to continue. Please try again.',
      );
      return false;
    }
  }

  void skipLogin() {
    state = state.copyWith(
      status: LoginStatus.success,
      token: 'guest-token',
      username: 'Guest Shopper',
      clearError: true,
    );
  }

  void logout() {
    state = const LoginState();
  }
}
