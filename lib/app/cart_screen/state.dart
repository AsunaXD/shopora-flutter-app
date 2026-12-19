import '../../constants/app_constants.dart';
import '../../models/cart_item.dart';

class CartState {
  const CartState({
    this.items = const [],
    this.promoCode,
    this.promoApplied = false,
    this.promoMessage,
  });

  final List<CartItem> items;
  final String? promoCode;
  final bool promoApplied;
  final String? promoMessage;

  bool get isEmpty => items.isEmpty;

  int get totalQuantity =>
      items.fold<int>(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      items.fold<double>(0.0, (sum, item) => sum + item.lineTotal);

  double get discount =>
      promoApplied ? subtotal * AppConstants.demoPromoDiscountRate : 0.0;

  double get shippingFee {
    if (items.isEmpty) return 0.0;
    return subtotal >= AppConstants.freeShippingThreshold
        ? 0.0
        : AppConstants.standardShippingFee;
  }

  double get total => (subtotal - discount + shippingFee).clamp(0.0, 999999.0);

  CartState copyWith({
    List<CartItem>? items,
    String? promoCode,
    bool? promoApplied,
    String? promoMessage,
    bool clearPromo = false,
  }) {
    return CartState(
      items: items ?? this.items,
      promoCode: clearPromo ? null : (promoCode ?? this.promoCode),
      promoApplied: clearPromo ? false : (promoApplied ?? this.promoApplied),
      promoMessage: clearPromo ? null : (promoMessage ?? this.promoMessage),
    );
  }
}
