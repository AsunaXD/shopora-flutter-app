import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/constants.dart';
import '../../routes/routes.dart';
import '../../widgets/widgets.dart';
import '../cart_screen/provider.dart';
import 'provider.dart';

/// Checkout screen inspired by Image 5's address & payment radio cards,
/// combined with full customer detail validation & mock order placement.
class CheckoutView extends ConsumerStatefulWidget {
  const CheckoutView({super.key});

  @override
  ConsumerState<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends ConsumerState<CheckoutView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _zipController = TextEditingController();

  static const _paymentOptions = <_PaymentOption>[
    _PaymentOption(
      label: 'Credit Card',
      subtitle: 'Visa, Mastercard, Amex',
      icon: Icons.credit_card_rounded,
    ),
    _PaymentOption(
      label: 'Debit Card',
      subtitle: 'Direct bank card payment',
      icon: Icons.payment_rounded,
    ),
    _PaymentOption(
      label: 'Cash on Delivery',
      subtitle: 'Pay when order arrives',
      icon: Icons.payments_outlined,
    ),
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _zipController.dispose();
    super.dispose();
  }

  Future<void> _submitOrder() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();

    final fullAddress =
        '${_addressController.text.trim()}, ${_cityController.text.trim()} ${_zipController.text.trim()}';

    final order = await ref.read(checkoutControllerProvider.notifier).placeOrder(
          customerName: _nameController.text,
          email: _emailController.text,
          phone: _phoneController.text,
          address: fullAddress,
        );

    if (order != null && mounted) {
      context.goToOrderConfirmation(order);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartState = ref.watch(cartControllerProvider);
    final checkoutState = ref.watch(checkoutControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Checkout')),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal.w,
                14.h,
                AppSpacing.screenHorizontal.w,
                24.h,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Address Label selector (Image 5)
                    Text('Delivery Address Type', style: AppTextStyles.titleMedium),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Expanded(
                          child: _AddressTypeCard(
                            label: 'Home',
                            subtitle: 'Personal delivery',
                            icon: Icons.home_outlined,
                            selected:
                                checkoutState.selectedAddressLabel == 'Home',
                            onTap: () => ref
                                .read(checkoutControllerProvider.notifier)
                                .selectAddressLabel('Home'),
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: _AddressTypeCard(
                            label: 'Office',
                            subtitle: 'Work hours delivery',
                            icon: Icons.apartment_rounded,
                            selected:
                                checkoutState.selectedAddressLabel == 'Office',
                            onTap: () => ref
                                .read(checkoutControllerProvider.notifier)
                                .selectAddressLabel('Office'),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 18.h),

                    // Customer details form
                    Container(
                      padding: EdgeInsets.all(16.r),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(18.r),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Customer Details',
                              style: AppTextStyles.titleMedium),
                          SizedBox(height: 14.h),
                          _FieldLabel('Full Name'),
                          TextFormField(
                            controller: _nameController,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              hintText: 'John Doe',
                              prefixIcon: Icon(Icons.person_outline_rounded),
                            ),
                            validator: (v) {
                              if (v == null || v.trim().length < 2) {
                                return 'Please enter your full name.';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 12.h),
                          _FieldLabel('Email Address'),
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              hintText: 'john@example.com',
                              prefixIcon: Icon(Icons.email_outlined),
                            ),
                            validator: (v) {
                              final text = v?.trim() ?? '';
                              if (text.isEmpty ||
                                  !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                      .hasMatch(text)) {
                                return 'Enter a valid email address.';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 12.h),
                          _FieldLabel('Phone Number'),
                          TextFormField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              hintText: '+1 555 019 2834',
                              prefixIcon: Icon(Icons.phone_outlined),
                            ),
                            validator: (v) {
                              final digits =
                                  (v ?? '').replaceAll(RegExp(r'\D'), '');
                              if (digits.length < 7) {
                                return 'Enter a valid phone number.';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 12.h),
                          _FieldLabel('Street Address'),
                          TextFormField(
                            controller: _addressController,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              hintText: '784A, 3 Berwick St',
                              prefixIcon: Icon(Icons.location_on_outlined),
                            ),
                            validator: (v) {
                              if (v == null || v.trim().length < 5) {
                                return 'Please enter your shipping address.';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 12.h),
                          Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _FieldLabel('City'),
                                    TextFormField(
                                      controller: _cityController,
                                      textInputAction: TextInputAction.next,
                                      decoration: const InputDecoration(
                                        hintText: 'New York',
                                      ),
                                      validator: (v) {
                                        if (v == null || v.trim().isEmpty) {
                                          return 'Required';
                                        }
                                        return null;
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _FieldLabel('ZIP / Postal'),
                                    TextFormField(
                                      controller: _zipController,
                                      keyboardType: TextInputType.number,
                                      textInputAction: TextInputAction.done,
                                      decoration: const InputDecoration(
                                        hintText: '10001',
                                      ),
                                      validator: (v) {
                                        if (v == null || v.trim().length < 3) {
                                          return 'Invalid';
                                        }
                                        return null;
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 18.h),

                    // Payment Method cards (Image 5)
                    Text('Payment Method', style: AppTextStyles.titleMedium),
                    SizedBox(height: 10.h),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(18.r),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: List.generate(_paymentOptions.length, (i) {
                          final option = _paymentOptions[i];
                          final selected = checkoutState.selectedPaymentMethod ==
                              option.label;
                          return Column(
                            children: [
                              InkWell(
                                onTap: () => ref
                                    .read(checkoutControllerProvider.notifier)
                                    .selectPaymentMethod(option.label),
                                borderRadius: BorderRadius.circular(18.r),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 14.w,
                                    vertical: 14.h,
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 40.r,
                                        height: 40.r,
                                        decoration: BoxDecoration(
                                          color: selected
                                              ? AppColors.primarySoft
                                              : AppColors.surfaceVariant,
                                          borderRadius:
                                              BorderRadius.circular(10.r),
                                        ),
                                        child: Icon(
                                          option.icon,
                                          size: 20.sp,
                                          color: selected
                                              ? AppColors.primary
                                              : AppColors.charcoal,
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              option.label,
                                              style: AppTextStyles.labelLarge,
                                            ),
                                            Text(
                                              option.subtitle,
                                              style: AppTextStyles.bodySmall,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Icon(
                                        selected
                                            ? Icons.radio_button_checked_rounded
                                            : Icons.radio_button_off_rounded,
                                        color: selected
                                            ? AppColors.primary
                                            : AppColors.textHint,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              if (i < _paymentOptions.length - 1)
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 14.w),
                                  child: const Divider(),
                                ),
                            ],
                          );
                        }),
                      ),
                    ),
                    SizedBox(height: 18.h),

                    // Order summary snapshot
                    Container(
                      padding: EdgeInsets.all(16.r),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(18.r),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Order Summary (${cartState.totalQuantity} items)',
                            style: AppTextStyles.titleMedium,
                          ),
                          SizedBox(height: 10.h),
                          SummaryRow(
                            label: 'Subtotal',
                            value:
                                AppFormatters.formatCurrency(cartState.subtotal),
                          ),
                          SizedBox(height: 6.h),
                          SummaryRow(
                            label: 'Shipping',
                            value: cartState.shippingFee == 0
                                ? 'FREE'
                                : AppFormatters.formatCurrency(
                                    cartState.shippingFee),
                          ),
                          if (cartState.discount > 0) ...[
                            SizedBox(height: 6.h),
                            SummaryRow(
                              label: 'Discount',
                              value: AppFormatters.formatCurrency(
                                cartState.discount,
                                showNegative: true,
                              ),
                              valueColor: AppColors.success,
                            ),
                          ],
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: const Divider(),
                          ),
                          SummaryRow(
                            label: 'Total',
                            value:
                                AppFormatters.formatCurrency(cartState.total),
                            bold: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Pinned bottom Place Order bar (Image 5)
          Container(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.screenHorizontal.w,
              12.h,
              AppSpacing.screenHorizontal.w,
              MediaQuery.paddingOf(context).bottom + 12.h,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(22.r)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 16,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Total', style: AppTextStyles.bodySmall),
                    Text(
                      AppFormatters.formatCurrency(cartState.total),
                      style: AppTextStyles.headline.copyWith(fontSize: 20.sp),
                    ),
                  ],
                ),
                SizedBox(width: 20.w),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.charcoal,
                    ),
                    onPressed:
                        checkoutState.isSubmitting ? null : _submitOrder,
                    child: checkoutState.isSubmitting
                        ? SizedBox(
                            width: 22.r,
                            height: 22.r,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Place Order'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Text(
        text,
        style: AppTextStyles.labelSmall.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _AddressTypeCard extends StatelessWidget {
  const _AddressTypeCard({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: selected ? AppColors.primarySoft : AppColors.surface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20.sp,
              color: selected ? AppColors.primary : AppColors.textSecondary,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: AppTextStyles.labelLarge),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.labelSmall.copyWith(fontSize: 10.sp),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentOption {
  const _PaymentOption({
    required this.label,
    required this.subtitle,
    required this.icon,
  });

  final String label;
  final String subtitle;
  final IconData icon;
}
