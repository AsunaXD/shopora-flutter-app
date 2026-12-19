import 'dart:math';

import '../../models/cart_item.dart';
import '../../models/order.dart';

/// Mock order placement service for the assignment checkout flow.
class CheckoutService {
  const CheckoutService();

  Future<PlacedOrder> placeMockOrder({
    required String customerName,
    required String email,
    required String phone,
    required String address,
    required String addressLabel,
    required String paymentMethod,
    required List<CartItem> items,
    required double subtotal,
    required double shippingFee,
    required double discount,
    required double total,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    final randomNum = 100000 + Random().nextInt(900000);
    return PlacedOrder(
      orderId: '#SD-$randomNum',
      customerName: customerName.trim(),
      email: email.trim(),
      phone: phone.trim(),
      address: address.trim(),
      addressLabel: addressLabel,
      paymentMethod: paymentMethod,
      items: List<CartItem>.unmodifiable(items),
      subtotal: subtotal,
      shippingFee: shippingFee,
      discount: discount,
      total: total,
      createdAt: DateTime.now(),
    );
  }
}
