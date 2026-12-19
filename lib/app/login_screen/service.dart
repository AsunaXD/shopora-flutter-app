import 'package:dio/dio.dart';

/// Demo login service.
/// Accepts any credentials (e.g. `111111` / `111111`) or skip flow
/// so reviewers can jump straight into the shopping experience.
class LoginService {
  LoginService(this._dio);

  final Dio _dio;

  Future<String> demoLogin({
    required String username,
    required String password,
  }) async {
    assert(_dio.options.baseUrl.isNotEmpty);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    return 'demo-token-${username.trim().isEmpty ? 'guest' : username.trim()}';
  }
}
