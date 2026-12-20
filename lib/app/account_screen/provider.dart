import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../constants/app_constants.dart';
import '../../provider/order_history_provider.dart';
import '../cart_screen/provider.dart';
import '../home_screen/provider.dart';
import '../login_screen/provider.dart';
import 'state.dart';

export 'state.dart';

part 'provider.g.dart';

/// Aggregates Account tab data and encapsulates all account-related business logic.
@riverpod
class AccountController extends _$AccountController {
  @override
  AccountState build() {
    final loginState = ref.watch(loginControllerProvider);
    final homeState = ref.watch(homeControllerProvider);
    final cartState = ref.watch(cartControllerProvider);
    final orders = ref.watch(orderHistoryProvider);

    final displayName = loginState.username.trim().isEmpty
        ? 'Guest Shopper'
        : loginState.username.trim();

    return AccountState(
      displayName: displayName,
      initials: _computeInitials(displayName),
      ordersCount: orders.length,
      wishlistCount: homeState.wishlistIds.length,
      cartCount: cartState.totalQuantity,
      cartTotal: cartState.total,
      isCartEmpty: cartState.isEmpty,
      promoApplied: cartState.promoApplied,
      recentOrders: orders.take(3).toList(),
    );
  }

  String _computeInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'G';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  PromoApplyResult applyMemberPromo() {
    final cartState = ref.read(cartControllerProvider);
    if (cartState.isEmpty) return PromoApplyResult.emptyCart;
    ref
        .read(cartControllerProvider.notifier)
        .applyPromoCode(AppConstants.demoPromoCode);
    return PromoApplyResult.applied;
  }

  void clearCart() {
    ref.read(cartControllerProvider.notifier).clearCart();
  }

  void logout() {
    ref.read(loginControllerProvider.notifier).logout();
  }
}
