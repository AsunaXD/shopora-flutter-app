// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(productDetailService)
final productDetailServiceProvider = ProductDetailServiceProvider._();

final class ProductDetailServiceProvider
    extends
        $FunctionalProvider<
          ProductDetailService,
          ProductDetailService,
          ProductDetailService
        >
    with $Provider<ProductDetailService> {
  ProductDetailServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productDetailServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productDetailServiceHash();

  @$internal
  @override
  $ProviderElement<ProductDetailService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProductDetailService create(Ref ref) {
    return productDetailService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductDetailService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductDetailService>(value),
    );
  }
}

String _$productDetailServiceHash() =>
    r'5d09fae573a769ccc4c2fe77fdd1e172832bc721';

/// Manages product detail selections, live total price calculation, and cart addition.

@ProviderFor(ProductDetailController)
final productDetailControllerProvider = ProductDetailControllerFamily._();

/// Manages product detail selections, live total price calculation, and cart addition.
final class ProductDetailControllerProvider
    extends $NotifierProvider<ProductDetailController, ProductDetailState> {
  /// Manages product detail selections, live total price calculation, and cart addition.
  ProductDetailControllerProvider._({
    required ProductDetailControllerFamily super.from,
    required Product super.argument,
  }) : super(
         retry: null,
         name: r'productDetailControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$productDetailControllerHash();

  @override
  String toString() {
    return r'productDetailControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ProductDetailController create() => ProductDetailController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductDetailState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductDetailState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ProductDetailControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$productDetailControllerHash() =>
    r'beca1b70cb86e7b296997702daeb383a55c689e2';

/// Manages product detail selections, live total price calculation, and cart addition.

final class ProductDetailControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ProductDetailController,
          ProductDetailState,
          ProductDetailState,
          ProductDetailState,
          Product
        > {
  ProductDetailControllerFamily._()
    : super(
        retry: null,
        name: r'productDetailControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Manages product detail selections, live total price calculation, and cart addition.

  ProductDetailControllerProvider call(Product product) =>
      ProductDetailControllerProvider._(argument: product, from: this);

  @override
  String toString() => r'productDetailControllerProvider';
}

/// Manages product detail selections, live total price calculation, and cart addition.

abstract class _$ProductDetailController extends $Notifier<ProductDetailState> {
  late final _$args = ref.$arg as Product;
  Product get product => _$args;

  ProductDetailState build(Product product);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ProductDetailState, ProductDetailState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ProductDetailState, ProductDetailState>,
              ProductDetailState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
