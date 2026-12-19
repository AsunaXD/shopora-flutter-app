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
@Riverpod(keepAlive: true)
class CartController extends _$CartController {
  @override
  CartState build() => const CartState();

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

    state = state.copyWith(items: updated);
  }

  void incrementQuantity(String key) {
    final updated = state.items.map((item) {
      if (item.key == key) {
        return item.copyWith(quantity: item.quantity + 1);
      }
      return item;
    }).toList();
    state = state.copyWith(items: updated);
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
    state = state.copyWith(items: updated);
  }

  void removeItem(String key) {
    final updated = state.items.where((item) => item.key != key).toList();
    state = state.copyWith(items: updated);
  }

  bool applyPromoCode(String rawCode) {
    final code = rawCode.trim().toUpperCase();
    if (code.isEmpty) {
      state = state.copyWith(
        promoApplied: false,
        promoMessage: 'Enter a promo code (try ${AppConstants.demoPromoCode}).',
      );
      return false;
    }

    final valid = ref.read(cartServiceProvider).validatePromoCode(code);
    if (valid) {
      state = state.copyWith(
        promoCode: code,
        promoApplied: true,
        promoMessage: '10% discount applied with $code!',
      );
      return true;
    } else {
      state = state.copyWith(
        promoApplied: false,
        promoCode: code,
        promoMessage: 'Invalid code. Try ${AppConstants.demoPromoCode} for 10% off.',
      );
      return false;
    }
  }

  void removePromo() {
    state = state.copyWith(clearPromo: true);
  }

  void clearCart() {
    state = const CartState();
  }
}
