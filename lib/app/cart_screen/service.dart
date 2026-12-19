import '../../constants/app_constants.dart';

/// Cart helper service for promo validation and local calculations.
class CartService {
  const CartService();

  bool validatePromoCode(String code) {
    return code.trim().toUpperCase() == AppConstants.demoPromoCode;
  }
}
