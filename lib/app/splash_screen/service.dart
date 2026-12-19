import 'package:dio/dio.dart';

import '../../constants/app_constants.dart';

/// Handles initialization tasks performed during app startup.
class SplashService {
  SplashService(this._dio);

  final Dio _dio;

  /// Runs lightweight startup checks (e.g. session lookup, remote config, splash delay).
  Future<void> initialize() async {
    // Keep a minimum splash display duration while reserving _dio for future bootstrap API calls.
    assert(_dio.options.baseUrl.isNotEmpty);
    await Future<void>.delayed(AppConstants.splashDuration);
  }
}
