import '../../models/order.dart';

enum PromoApplyResult { applied, emptyCart }

/// Pure immutable state holder for Account screen (variables only).
class AccountState {
  const AccountState({
    this.displayName = 'Guest Shopper',
    this.initials = 'G',
    this.ordersCount = 0,
    this.wishlistCount = 0,
    this.cartCount = 0,
    this.cartTotal = 0.0,
    this.isCartEmpty = true,
    this.promoApplied = false,
    this.recentOrders = const [],
  });

  final String displayName;
  final String initials;
  final int ordersCount;
  final int wishlistCount;
  final int cartCount;
  final double cartTotal;
  final bool isCartEmpty;
  final bool promoApplied;
  final List<PlacedOrder> recentOrders;

  AccountState copyWith({
    String? displayName,
    String? initials,
    int? ordersCount,
    int? wishlistCount,
    int? cartCount,
    double? cartTotal,
    bool? isCartEmpty,
    bool? promoApplied,
    List<PlacedOrder>? recentOrders,
  }) {
    return AccountState(
      displayName: displayName ?? this.displayName,
      initials: initials ?? this.initials,
      ordersCount: ordersCount ?? this.ordersCount,
      wishlistCount: wishlistCount ?? this.wishlistCount,
      cartCount: cartCount ?? this.cartCount,
      cartTotal: cartTotal ?? this.cartTotal,
      isCartEmpty: isCartEmpty ?? this.isCartEmpty,
      promoApplied: promoApplied ?? this.promoApplied,
      recentOrders: recentOrders ?? this.recentOrders,
    );
  }
}
