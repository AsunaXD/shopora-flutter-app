// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(splashService)
final splashServiceProvider = SplashServiceProvider._();

final class SplashServiceProvider
    extends $FunctionalProvider<SplashService, SplashService, SplashService>
    with $Provider<SplashService> {
  SplashServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'splashServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$splashServiceHash();

  @$internal
  @override
  $ProviderElement<SplashService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SplashService create(Ref ref) {
    return splashService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SplashService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SplashService>(value),
    );
  }
}

String _$splashServiceHash() => r'a285effb55632db407eb9a025c0fafe0a3278bef';

@ProviderFor(SplashController)
final splashControllerProvider = SplashControllerProvider._();

final class SplashControllerProvider
    extends $NotifierProvider<SplashController, SplashState> {
  SplashControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'splashControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$splashControllerHash();

  @$internal
  @override
  SplashController create() => SplashController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SplashState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SplashState>(value),
    );
  }
}

String _$splashControllerHash() => r'a6340b2384176cc7ecc61506f880ba9fb65a9dee';

abstract class _$SplashController extends $Notifier<SplashState> {
  SplashState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SplashState, SplashState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SplashState, SplashState>,
              SplashState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
