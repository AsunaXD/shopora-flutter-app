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

@ProviderFor(ProductDetailController)
final productDetailControllerProvider = ProductDetailControllerFamily._();

final class ProductDetailControllerProvider
    extends $NotifierProvider<ProductDetailController, ProductDetailState> {
  ProductDetailControllerProvider._({
    required ProductDetailControllerFamily super.from,
    required int super.argument,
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
    r'44684d0f607d81f49231f4cf112f96066684e9ff';

final class ProductDetailControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          ProductDetailController,
          ProductDetailState,
          ProductDetailState,
          ProductDetailState,
          int
        > {
  ProductDetailControllerFamily._()
    : super(
        retry: null,
        name: r'productDetailControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ProductDetailControllerProvider call(int productId) =>
      ProductDetailControllerProvider._(argument: productId, from: this);

  @override
  String toString() => r'productDetailControllerProvider';
}

abstract class _$ProductDetailController extends $Notifier<ProductDetailState> {
  late final _$args = ref.$arg as int;
  int get productId => _$args;

  ProductDetailState build(int productId);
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
