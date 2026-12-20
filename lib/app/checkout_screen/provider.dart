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

/// Manages checkout selections, form validation rules, address formatting, and order placement.
@riverpod
class CheckoutController extends _$CheckoutController {
  static final _emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final _nonDigitsRegex = RegExp(r'\D');

  @override
  CheckoutState build() => const CheckoutState();

  void selectAddressLabel(String label) {
    state = state.copyWith(selectedAddressLabel: label);
  }

  void selectPaymentMethod(String method) {
    state = state.copyWith(selectedPaymentMethod: method);
  }

  String? validateName(String? value) {
    if (value == null || value.trim().length < 2) {
      return 'Please enter your full name.';
    }
    return null;
  }

  String? validateEmail(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty || !_emailRegex.hasMatch(text)) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  String? validatePhone(String? value) {
    final digits = (value ?? '').replaceAll(_nonDigitsRegex, '');
    if (digits.length < 7) {
      return 'Enter a valid phone number.';
    }
    return null;
  }

  String? validateAddress(String? value) {
    if (value == null || value.trim().length < 5) {
      return 'Please enter your shipping address.';
    }
    return null;
  }

  String? validateCity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Required';
    }
    return null;
  }

  String? validateZip(String? value) {
    if (value == null || value.trim().length < 3) {
      return 'Invalid';
    }
    return null;
  }

  String formatFullAddress({
    required String street,
    required String city,
    required String zip,
  }) {
    return '${street.trim()}, ${city.trim()} ${zip.trim()}';
  }

  Future<PlacedOrder?> placeOrder({
    required String customerName,
    required String email,
    required String phone,
    required String streetAddress,
    required String city,
    required String zip,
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
      final fullAddress = formatFullAddress(
        street: streetAddress,
        city: city,
        zip: zip,
      );
      final order = await ref.read(checkoutServiceProvider).placeMockOrder(
            customerName: customerName,
            email: email,
            phone: phone,
            address: fullAddress,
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
