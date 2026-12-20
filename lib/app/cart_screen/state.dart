import '../../models/cart_item.dart';

/// Pure immutable state holder for Cart screen (variables only — calculations live in CartController).
class CartState {
  const CartState({
    this.items = const [],
    this.promoCode,
    this.promoApplied = false,
    this.promoMessage,
    this.isEmpty = true,
    this.totalQuantity = 0,
    this.subtotal = 0.0,
    this.discount = 0.0,
    this.shippingFee = 0.0,
    this.remainingForFreeShipping = 0.0,
    this.total = 0.0,
  });

  final List<CartItem> items;
  final String? promoCode;
  final bool promoApplied;
  final String? promoMessage;
  final bool isEmpty;
  final int totalQuantity;
  final double subtotal;
  final double discount;
  final double shippingFee;
  final double remainingForFreeShipping;
  final double total;

  CartState copyWith({
    List<CartItem>? items,
    String? promoCode,
    bool? promoApplied,
    String? promoMessage,
    bool? isEmpty,
    int? totalQuantity,
    double? subtotal,
    double? discount,
    double? shippingFee,
    double? remainingForFreeShipping,
    double? total,
    bool clearPromo = false,
  }) {
    return CartState(
      items: items ?? this.items,
      promoCode: clearPromo ? null : (promoCode ?? this.promoCode),
      promoApplied: clearPromo ? false : (promoApplied ?? this.promoApplied),
      promoMessage: clearPromo ? null : (promoMessage ?? this.promoMessage),
      isEmpty: isEmpty ?? this.isEmpty,
      totalQuantity: totalQuantity ?? this.totalQuantity,
      subtotal: subtotal ?? this.subtotal,
      discount: discount ?? this.discount,
      shippingFee: shippingFee ?? this.shippingFee,
      remainingForFreeShipping:
          remainingForFreeShipping ?? this.remainingForFreeShipping,
      total: total ?? this.total,
    );
  }
}
