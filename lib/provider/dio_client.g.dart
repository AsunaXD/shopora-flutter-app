// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dio_client.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Shared Dio HTTP client configured with base URL, 30s timeouts,
/// error mapping interceptor, and debug logging.
/// Services should pass relative endpoint paths only (e.g. `/products`).

@ProviderFor(dioClient)
final dioClientProvider = DioClientProvider._();

/// Shared Dio HTTP client configured with base URL, 30s timeouts,
/// error mapping interceptor, and debug logging.
/// Services should pass relative endpoint paths only (e.g. `/products`).

final class DioClientProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Shared Dio HTTP client configured with base URL, 30s timeouts,
  /// error mapping interceptor, and debug logging.
  /// Services should pass relative endpoint paths only (e.g. `/products`).
  DioClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dioClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dioClientHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return dioClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$dioClientHash() => r'b79db8ec807d2ecf720608bb78204a7a33fe202f';
