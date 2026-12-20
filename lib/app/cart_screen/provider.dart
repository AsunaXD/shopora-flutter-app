import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../constants/app_constants.dart';
import '../../models/cart_item.dart';
import '../../models/product.dart';
import 'service.dart';
import 'state.dart';

export '../../models/cart_item.dart';
export 'service.dart';
export 'state.dart';

part 'provider.g.dart';

@riverpod
CartService cartService(Ref ref) => const CartService();

/// Global cart state kept alive across all screens.
/// All pricing, shipping, discount, and quantity calculations live here.
@Riverpod(keepAlive: true)
class CartController extends _$CartController {
  @override
  CartState build() => const CartState();

  CartState _computeState({
    required List<CartItem> items,
    required String? promoCode,
    required bool promoApplied,
    required String? promoMessage,
  }) {
    final isEmpty = items.isEmpty;
    final totalQuantity =
        items.fold<int>(0, (sum, item) => sum + item.quantity);
    final subtotal =
        items.fold<double>(0.0, (sum, item) => sum + item.lineTotal);
    final discount =
        promoApplied ? subtotal * AppConstants.demoPromoDiscountRate : 0.0;
    final shippingFee = isEmpty
        ? 0.0
        : (subtotal >= AppConstants.freeShippingThreshold
            ? 0.0
            : AppConstants.standardShippingFee);
    final remainingForFreeShipping =
        (AppConstants.freeShippingThreshold - subtotal).clamp(0.0, 999999.0);
    final total = (subtotal - discount + shippingFee).clamp(0.0, 999999.0);

    return CartState(
      items: items,
      promoCode: promoCode,
      promoApplied: promoApplied,
      promoMessage: promoMessage,
      isEmpty: isEmpty,
      totalQuantity: totalQuantity,
      subtotal: subtotal,
      discount: discount,
      shippingFee: shippingFee,
      remainingForFreeShipping: remainingForFreeShipping,
      total: total,
    );
  }

  void addProduct(
    Product product, {
    int quantity = 1,
    String? selectedSize,
    String? selectedColorName,
  }) {
    final incoming = CartItem(
      product: product,
      quantity: quantity,
      selectedSize: selectedSize,
      selectedColorName: selectedColorName,
    );

    final existingIndex = state.items.indexWhere((i) => i.key == incoming.key);
    final updated = List<CartItem>.from(state.items);

    if (existingIndex >= 0) {
      final current = updated[existingIndex];
      updated[existingIndex] =
          current.copyWith(quantity: current.quantity + quantity);
    } else {
      updated.add(incoming);
    }

    state = _computeState(
      items: updated,
      promoCode: state.promoCode,
      promoApplied: state.promoApplied,
      promoMessage: state.promoMessage,
    );
  }

  void incrementQuantity(String key) {
    final updated = state.items.map((item) {
      if (item.key == key) {
        return item.copyWith(quantity: item.quantity + 1);
      }
      return item;
    }).toList();
    state = _computeState(
      items: updated,
      promoCode: state.promoCode,
      promoApplied: state.promoApplied,
      promoMessage: state.promoMessage,
    );
  }

  void decrementQuantity(String key) {
    final updated = <CartItem>[];
    for (final item in state.items) {
      if (item.key == key) {
        if (item.quantity > 1) {
          updated.add(item.copyWith(quantity: item.quantity - 1));
        }
      } else {
        updated.add(item);
      }
    }
    state = _computeState(
      items: updated,
      promoCode: state.promoCode,
      promoApplied: state.promoApplied,
      promoMessage: state.promoMessage,
    );
  }

  void removeItem(String key) {
    final updated = state.items.where((item) => item.key != key).toList();
    state = _computeState(
      items: updated,
      promoCode: state.promoCode,
      promoApplied: state.promoApplied,
      promoMessage: state.promoMessage,
    );
  }

  bool applyPromoCode(String rawCode) {
    final code = rawCode.trim().toUpperCase();
    if (code.isEmpty) {
      state = _computeState(
        items: state.items,
        promoCode: null,
        promoApplied: false,
        promoMessage:
            'Enter a promo code (try ${AppConstants.demoPromoCode}).',
      );
      return false;
    }

    final valid = ref.read(cartServiceProvider).validatePromoCode(code);
    if (valid) {
      state = _computeState(
        items: state.items,
        promoCode: code,
        promoApplied: true,
        promoMessage: '10% discount applied with $code!',
      );
      return true;
    } else {
      state = _computeState(
        items: state.items,
        promoCode: code,
        promoApplied: false,
        promoMessage:
            'Invalid code. Try ${AppConstants.demoPromoCode} for 10% off.',
      );
      return false;
    }
  }

  void removePromo() {
    state = _computeState(
      items: state.items,
      promoCode: null,
      promoApplied: false,
      promoMessage: null,
    );
  }

  void clearCart() {
    state = const CartState();
  }
}
