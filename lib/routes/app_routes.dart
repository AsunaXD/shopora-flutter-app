/// Route paths and names used across the app.
class AppRoutes {
  AppRoutes._();

  static const String splashPath = '/';
  static const String splashName = 'splash';

  static const String loginPath = '/login';
  static const String loginName = 'login';

  // Persistent bottom-nav shell tabs
  static const String homePath = '/home';
  static const String homeName = 'home';

  static const String wishlistPath = '/wishlist';
  static const String wishlistName = 'wishlist';

  static const String cartPath = '/cart';
  static const String cartName = 'cart';

  static const String accountPath = '/account';
  static const String accountName = 'account';

  // Full-screen flows
  static const String productDetailPath = '/product/:id';
  static const String productDetailName = 'product_detail';

  static const String checkoutPath = '/checkout';
  static const String checkoutName = 'checkout';

  static const String orderConfirmationPath = '/order-confirmation';
  static const String orderConfirmationName = 'order_confirmation';
}
