import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../provider/dio_client.dart';
import 'service.dart';
import 'state.dart';

export 'service.dart';
export 'state.dart';

part 'provider.g.dart';

@riverpod
SplashService splashService(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  return SplashService(dio);
}

@riverpod
class SplashController extends _$SplashController {
  @override
  SplashState build() {
    Future.microtask(initialize);
    return const SplashState(status: SplashStatus.loading);
  }

  Future<void> initialize() async {
    state = state.copyWith(status: SplashStatus.loading, clearError: true);

    try {
      await ref.read(splashServiceProvider).initialize();
      if (!ref.mounted) return;
      state = state.copyWith(status: SplashStatus.ready);
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(
        status: SplashStatus.error,
        errorMessage: 'Failed to initialize app. Please try again.',
      );
    }
  }
}
