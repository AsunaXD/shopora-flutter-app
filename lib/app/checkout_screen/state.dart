import '../../models/order.dart';

enum CheckoutStatus { initial, submitting, success, error }

/// Pure immutable state holder for Checkout screen (variables only).
class CheckoutState {
  const CheckoutState({
    this.status = CheckoutStatus.initial,
    this.selectedAddressLabel = 'Home',
    this.selectedPaymentMethod = 'Credit Card',
    this.placedOrder,
    this.errorMessage,
  });

  final CheckoutStatus status;
  final String selectedAddressLabel;
  final String selectedPaymentMethod;
  final PlacedOrder? placedOrder;
  final String? errorMessage;

  CheckoutState copyWith({
    CheckoutStatus? status,
    String? selectedAddressLabel,
    String? selectedPaymentMethod,
    PlacedOrder? placedOrder,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CheckoutState(
      status: status ?? this.status,
      selectedAddressLabel: selectedAddressLabel ?? this.selectedAddressLabel,
      selectedPaymentMethod:
          selectedPaymentMethod ?? this.selectedPaymentMethod,
      placedOrder: placedOrder ?? this.placedOrder,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
