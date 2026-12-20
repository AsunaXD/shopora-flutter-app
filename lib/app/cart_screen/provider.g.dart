// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(cartService)
final cartServiceProvider = CartServiceProvider._();

final class CartServiceProvider
    extends $FunctionalProvider<CartService, CartService, CartService>
    with $Provider<CartService> {
  CartServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartServiceHash();

  @$internal
  @override
  $ProviderElement<CartService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CartService create(Ref ref) {
    return cartService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CartService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CartService>(value),
    );
  }
}

String _$cartServiceHash() => r'f034a78169b1d1e95d83094f236683545ec23e47';

/// Global cart state kept alive across all screens.
/// All pricing, shipping, discount, and quantity calculations live here.

@ProviderFor(CartController)
final cartControllerProvider = CartControllerProvider._();

/// Global cart state kept alive across all screens.
/// All pricing, shipping, discount, and quantity calculations live here.
final class CartControllerProvider
    extends $NotifierProvider<CartController, CartState> {
  /// Global cart state kept alive across all screens.
  /// All pricing, shipping, discount, and quantity calculations live here.
  CartControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cartControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cartControllerHash();

  @$internal
  @override
  CartController create() => CartController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CartState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CartState>(value),
    );
  }
}

String _$cartControllerHash() => r'b9c6048d19a6434ec362ccba0194f178c865d0e1';

/// Global cart state kept alive across all screens.
/// All pricing, shipping, discount, and quantity calculations live here.

abstract class _$CartController extends $Notifier<CartState> {
  CartState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<CartState, CartState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CartState, CartState>,
              CartState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
