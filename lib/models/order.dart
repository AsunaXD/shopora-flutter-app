import 'cart_item.dart';

class PlacedOrder {
  const PlacedOrder({
    required this.orderId,
    required this.customerName,
    required this.email,
    required this.phone,
    required this.address,
    required this.addressLabel,
    required this.paymentMethod,
    required this.items,
    required this.subtotal,
    required this.shippingFee,
    required this.discount,
    required this.total,
    required this.createdAt,
  });

  final String orderId;
  final String customerName;
  final String email;
  final String phone;
  final String address;
  final String addressLabel;
  final String paymentMethod;
  final List<CartItem> items;
  final double subtotal;
  final double shippingFee;
  final double discount;
  final double total;
  final DateTime createdAt;

  int get totalItemCount =>
      items.fold<int>(0, (sum, item) => sum + item.quantity);

  DateTime get estimatedDelivery => createdAt.add(const Duration(days: 4));
}
