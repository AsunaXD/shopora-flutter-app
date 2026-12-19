/// Central app constants: API config, timeouts, strings, and business rules.
class AppConstants {
  AppConstants._();

  // App metadata
  static const String appName = 'Shopora';
  static const String appTagline = 'Your shopping destination for everything.';

  // API (Base URL is consumed exclusively in DioClient; services call endpoints only.)
  static const String baseUrl = 'https://fakestoreapi.com';
  static const String productsEndpoint = '/products';
  static const String loginEndpoint = '/auth/login';

  // Network timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Timings
  static const Duration splashDuration = Duration(seconds: 5);

  // Cart & pricing rules
  static const double freeShippingThreshold = 100.0;
  static const double standardShippingFee = 9.99;
  static const String demoPromoCode = 'SAVE10';
  static const double demoPromoDiscountRate = 0.10;

  // Responsive design base size (matches modern iPhone 14/15 logical width/height)
  static const double designWidth = 390;
  static const double designHeight = 844;
}
