enum SplashStatus { initial, loading, ready, error }

class SplashState {
  const SplashState({
    this.status = SplashStatus.initial,
    this.errorMessage,
  });

  final SplashStatus status;
  final String? errorMessage;

  bool get isReady => status == SplashStatus.ready;
  bool get hasError => status == SplashStatus.error;

  SplashState copyWith({
    SplashStatus? status,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SplashState(
      status: status ?? this.status,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
