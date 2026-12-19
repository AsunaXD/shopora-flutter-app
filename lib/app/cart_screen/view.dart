import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/constants.dart';
import '../../routes/routes.dart';
import '../../widgets/widgets.dart';
import 'provider.dart';

/// My Cart screen replicating Image 5's clean item cards, summary block,
/// coupon input (`SAVE10`), and pinned "Proceed to Checkout" action bar.
class CartView extends ConsumerStatefulWidget {
  const CartView({super.key});

  @override
  ConsumerState<CartView> createState() => _CartViewState();
}

class _CartViewState extends ConsumerState<CartView> {
  final _promoController = TextEditingController();

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartState = ref.watch(cartControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('My Cart'),
        actions: [
          if (!cartState.isEmpty)
            IconButton(
              tooltip: 'Clear cart',
              onPressed: () =>
                  ref.read(cartControllerProvider.notifier).clearCart(),
              icon: Icon(
                Icons.delete_outline_rounded,
                size: 22.sp,
                color: AppColors.textSecondary,
              ),
            ),
        ],
      ),
      body: cartState.isEmpty
          ? EmptyStateView(
              icon: Icons.shopping_cart_outlined,
              title: 'Your cart is empty',
              subtitle:
                  'Explore our products and add your favorites to the cart.',
              actionLabel: 'Start Shopping',
              onAction: () => context.goToHome(),
            )
          : Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.screenHorizontal.w,
                      12.h,
                      AppSpacing.screenHorizontal.w,
                      24.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Free shipping progress indicator
                        if (cartState.shippingFee > 0)
                          Container(
                            width: double.infinity,
                            margin: EdgeInsets.only(bottom: 14.h),
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 10.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primarySoft,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.local_shipping_outlined,
                                  size: 18.sp,
                                  color: AppColors.primary,
                                ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: Text(
                                    'Add ${AppFormatters.formatCurrency(AppConstants.freeShippingThreshold - cartState.subtotal)} more for free shipping!',
                                    style: AppTextStyles.bodySmall.copyWith(
                                      color: AppColors.primaryDark,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          Container(
                            width: double.infinity,
                            margin: EdgeInsets.only(bottom: 14.h),
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 10.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.successSoft,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.check_circle_rounded,
                                  size: 18.sp,
                                  color: AppColors.success,
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  'You unlocked free standard shipping!',
                                  style: AppTextStyles.bodySmall.copyWith(
                                    color: AppColors.success,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // Cart items
                        ...cartState.items.map(
                          (item) => Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: _CartItemCard(
                              item: item,
                              onIncrement: () => ref
                                  .read(cartControllerProvider.notifier)
                                  .incrementQuantity(item.key),
                              onDecrement: () => ref
                                  .read(cartControllerProvider.notifier)
                                  .decrementQuantity(item.key),
                              onRemove: () => ref
                                  .read(cartControllerProvider.notifier)
                                  .removeItem(item.key),
                            ),
                          ),
                        ),
                        SizedBox(height: 8.h),

                        // Coupon box (Image 5)
                        Text('Coupon', style: AppTextStyles.labelLarge),
                        SizedBox(height: 8.h),
                        Container(
                          padding: EdgeInsets.fromLTRB(14.w, 4.h, 8.w, 4.h),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceVariant,
                            borderRadius: BorderRadius.circular(14.r),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _promoController,
                                  textCapitalization:
                                      TextCapitalization.characters,
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: AppColors.textPrimary,
                                  ),
                                  decoration: InputDecoration(
                                    hintText:
                                        'Enter Coupon Code (${AppConstants.demoPromoCode})',
                                    filled: false,
                                    border: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  FocusScope.of(context).unfocus();
                                  if (cartState.promoApplied) {
                                    _promoController.clear();
                                    ref
                                        .read(cartControllerProvider.notifier)
                                        .removePromo();
                                  } else {
                                    ref
                                        .read(cartControllerProvider.notifier)
                                        .applyPromoCode(_promoController.text);
                                  }
                                },
                                child: Text(
                                  cartState.promoApplied ? 'Remove' : 'Apply',
                                  style: AppTextStyles.labelLarge.copyWith(
                                    color: cartState.promoApplied
                                        ? AppColors.error
                                        : AppColors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (cartState.promoMessage != null) ...[
                          SizedBox(height: 6.h),
                          Text(
                            cartState.promoMessage!,
                            style: AppTextStyles.bodySmall.copyWith(
                              color: cartState.promoApplied
                                  ? AppColors.success
                                  : AppColors.error,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                        SizedBox(height: 20.h),

                        // Summary block (Image 5)
                        Container(
                          padding: EdgeInsets.all(16.r),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(18.r),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Column(
                            children: [
                              SummaryRow(
                                label:
                                    'Subtotal (${cartState.totalQuantity} items)',
                                value: AppFormatters.formatCurrency(
                                    cartState.subtotal),
                              ),
                              SizedBox(height: 10.h),
                              SummaryRow(
                                label: 'Shipping Fee',
                                value: cartState.shippingFee == 0
                                    ? 'FREE'
                                    : AppFormatters.formatCurrency(
                                        cartState.shippingFee),
                                valueColor: cartState.shippingFee == 0
                                    ? AppColors.success
                                    : null,
                              ),
                              if (cartState.discount > 0) ...[
                                SizedBox(height: 10.h),
                                SummaryRow(
                                  label:
                                      'Discount (${cartState.promoCode ?? ''})',
                                  value: AppFormatters.formatCurrency(
                                    cartState.discount,
                                    showNegative: true,
                                  ),
                                  valueColor: AppColors.success,
                                ),
                              ],
                              Padding(
                                padding: EdgeInsets.symmetric(vertical: 12.h),
                                child: const Divider(),
                              ),
                              SummaryRow(
                                label: 'Total',
                                value: AppFormatters.formatCurrency(
                                    cartState.total),
                                bold: true,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Pinned bottom button
                Container(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.screenHorizontal.w,
                    12.h,
                    AppSpacing.screenHorizontal.w,
                    12.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 16,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.charcoal,
                    ),
                    onPressed: () => context.pushCheckout(),
                    child: Text(
                      'Proceed to Checkout • ${AppFormatters.formatCurrency(cartState.total)}',
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  const _CartItemCard({
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  final CartItem item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 78.r,
            height: 78.r,
            padding: EdgeInsets.all(8.r),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: ProductNetworkImage(imageUrl: item.product.image),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item.product.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelLarge.copyWith(fontSize: 13.sp),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    InkWell(
                      onTap: onRemove,
                      child: Padding(
                        padding: EdgeInsets.all(2.r),
                        child: Icon(
                          Icons.close_rounded,
                          size: 18.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                Text(
                  item.variantLabel,
                  style: AppTextStyles.bodySmall,
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppFormatters.formatCurrency(item.lineTotal),
                      style: AppTextStyles.price,
                    ),
                    QuantityStepper(
                      quantity: item.quantity,
                      showDeleteAtOne: true,
                      borderColor: AppColors.border,
                      onIncrement: onIncrement,
                      onDecrement: onDecrement,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
