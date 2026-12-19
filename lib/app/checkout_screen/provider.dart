import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../models/order.dart';
import '../../provider/order_history_provider.dart';
import '../cart_screen/provider.dart';
import 'service.dart';
import 'state.dart';

export '../../models/order.dart';
export 'service.dart';
export 'state.dart';

part 'provider.g.dart';

@riverpod
CheckoutService checkoutService(Ref ref) => const CheckoutService();

@riverpod
class CheckoutController extends _$CheckoutController {
  @override
  CheckoutState build() => const CheckoutState();

  void selectAddressLabel(String label) {
    state = state.copyWith(selectedAddressLabel: label);
  }

  void selectPaymentMethod(String method) {
    state = state.copyWith(selectedPaymentMethod: method);
  }

  Future<PlacedOrder?> placeOrder({
    required String customerName,
    required String email,
    required String phone,
    required String address,
  }) async {
    final cartState = ref.read(cartControllerProvider);
    if (cartState.isEmpty) {
      state = state.copyWith(
        status: CheckoutStatus.error,
        errorMessage: 'Your cart is empty.',
      );
      return null;
    }

    state = state.copyWith(status: CheckoutStatus.submitting, clearError: true);

    try {
      final order = await ref.read(checkoutServiceProvider).placeMockOrder(
            customerName: customerName,
            email: email,
            phone: phone,
            address: address,
            addressLabel: state.selectedAddressLabel,
            paymentMethod: state.selectedPaymentMethod,
            items: cartState.items,
            subtotal: cartState.subtotal,
            shippingFee: cartState.shippingFee,
            discount: cartState.discount,
            total: cartState.total,
          );
      if (!ref.mounted) return null;

      ref.read(orderHistoryProvider.notifier).addOrder(order);
      ref.read(cartControllerProvider.notifier).clearCart();
      state = state.copyWith(
        status: CheckoutStatus.success,
        placedOrder: order,
        clearError: true,
      );
      return order;
    } catch (_) {
      if (!ref.mounted) return null;
      state = state.copyWith(
        status: CheckoutStatus.error,
        errorMessage: 'Failed to place order. Please try again.',
      );
      return null;
    }
  }
}
