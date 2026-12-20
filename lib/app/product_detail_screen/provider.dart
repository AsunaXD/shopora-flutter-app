import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../models/product.dart';
import '../../provider/dio_client.dart';
import '../cart_screen/provider.dart';
import 'service.dart';
import 'state.dart';

export 'service.dart';
export 'state.dart';

part 'provider.g.dart';

class ProductColorOption {
  const ProductColorOption({required this.name, required this.color});
  final String name;
  final Color color;
}

@riverpod
ProductDetailService productDetailService(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  return ProductDetailService(dio);
}

/// Manages product detail selections, live total price calculation, and cart addition.
@riverpod
class ProductDetailController extends _$ProductDetailController {
  static const List<String> sizes = ['S', 'M', 'L', 'XL', 'XXL'];
  static const List<ProductColorOption> colorOptions = [
    ProductColorOption(name: 'Coral', color: Color(0xFFF24B4B)),
    ProductColorOption(name: 'Sand', color: Color(0xFFD6B59C)),
    ProductColorOption(name: 'Charcoal', color: Color(0xFF1F2937)),
    ProductColorOption(name: 'Brown', color: Color(0xFF92400E)),
    ProductColorOption(name: 'Slate', color: Color(0xFF64748B)),
  ];

  @override
  ProductDetailState build(Product product) {
    return ProductDetailState(
      selectedColorName: colorOptions.first.name,
      totalPrice: product.price,
    );
  }

  void selectSize(String size) {
    state = state.copyWith(selectedSize: size);
  }

  void selectColor(int index) {
    final safeIndex = index.clamp(0, colorOptions.length - 1);
    state = state.copyWith(
      selectedColorIndex: safeIndex,
      selectedColorName: colorOptions[safeIndex].name,
    );
  }

  void incrementQuantity() {
    final nextQty = state.quantity + 1;
    state = state.copyWith(
      quantity: nextQty,
      totalPrice: product.price * nextQty,
    );
  }

  void decrementQuantity() {
    if (state.quantity > 1) {
      final nextQty = state.quantity - 1;
      state = state.copyWith(
        quantity: nextQty,
        totalPrice: product.price * nextQty,
      );
    }
  }

  void toggleDescription() {
    state = state.copyWith(descriptionExpanded: !state.descriptionExpanded);
  }

  void addToCart() {
    ref.read(cartControllerProvider.notifier).addProduct(
          product,
          quantity: state.quantity,
          selectedSize: product.isClothing ? state.selectedSize : null,
          selectedColorName: state.selectedColorName,
        );
  }
}
