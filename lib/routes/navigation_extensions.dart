import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/order.dart';
import '../models/product.dart';
import 'app_routes.dart';

/// Shortcut navigation helpers so screens never hardcode route paths or names.
extension AppNavigationX on BuildContext {
  void goToSplash() => goNamed(AppRoutes.splashName);

  void goToLogin() => goNamed(AppRoutes.loginName);

  // Shell tabs (keeps bottom navbar visible & preserves tab state)
  void goToHome() => goNamed(AppRoutes.homeName);

  void goToWishlist() => goNamed(AppRoutes.wishlistName);

  void goToCart() => goNamed(AppRoutes.cartName);

  void goToAccount() => goNamed(AppRoutes.accountName);

  // Full-screen routes (push on top of the shell)
  Future<T?> pushProductDetail<T>(Product product) => pushNamed<T>(
    AppRoutes.productDetailName,
    pathParameters: {'id': product.id.toString()},
    extra: product,
  );

  Future<T?> pushCheckout<T>() => pushNamed<T>(AppRoutes.checkoutName);

  void goToOrderConfirmation(PlacedOrder order) =>
      goNamed(AppRoutes.orderConfirmationName, extra: order);

  // Backwards-friendly aliases pointing to shell tabs
  void pushCart() => goToCart();

  void pushWishlist() => goToWishlist();
}
