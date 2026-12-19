import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/constants.dart';
import '../../models/order.dart';
import '../../routes/routes.dart';
import '../../widgets/widgets.dart';

/// Order Confirmation screen inspired by Image 5's "Thank you for ordering!" card.
class OrderConfirmationView extends StatelessWidget {
  const OrderConfirmationView({super.key, required this.order});

  final PlacedOrder order;

  String _formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.screenHorizontal.w,
            vertical: 20.h,
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 28.h),
                      // Celebratory check badge with dots (Image 5)
                      SizedBox(
                        width: 140.r,
                        height: 120.r,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Positioned(
                              top: 8.h,
                              left: 24.w,
                              child: _Dot(size: 7.r, color: AppColors.primary),
                            ),
                            Positioned(
                              top: 18.h,
                              right: 18.w,
                              child: _Dot(size: 10.r, color: AppColors.star),
                            ),
                            Positioned(
                              bottom: 18.h,
                              left: 16.w,
                              child: _Dot(size: 9.r, color: AppColors.charcoal),
                            ),
                            Positioned(
                              bottom: 10.h,
                              right: 28.w,
                              child: _Dot(size: 6.r, color: AppColors.success),
                            ),
                            Container(
                              width: 78.r,
                              height: 78.r,
                              decoration: BoxDecoration(
                                color: AppColors.charcoal,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.14),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.check_rounded,
                                size: 40.sp,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        'Thank you for ordering!',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.headline.copyWith(fontSize: 24.sp),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Your order has been placed successfully.\nA confirmation has been prepared for ${order.customerName}.',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMedium,
                      ),
                      SizedBox(height: 24.h),

                      // Order ID & Status card (Image 5 style)
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(16.r),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(18.r),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Order ID',
                                      style: AppTextStyles.bodySmall,
                                    ),
                                    SizedBox(height: 2.h),
                                    Text(
                                      order.orderId,
                                      style: AppTextStyles.titleMedium,
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12.w,
                                    vertical: 5.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.charcoal,
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusFull.r,
                                    ),
                                  ),
                                  child: Text(
                                    'Confirmed',
                                    style: AppTextStyles.labelSmall.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              child: const Divider(),
                            ),
                            SummaryRow(
                              label: 'Customer',
                              value: order.customerName,
                              wrapValue: true,
                            ),
                            SizedBox(height: 8.h),
                            SummaryRow(
                              label: 'Phone',
                              value: order.phone,
                              wrapValue: true,
                            ),
                            SizedBox(height: 8.h),
                            SummaryRow(
                              label: 'Deliver To (${order.addressLabel})',
                              value: order.address,
                              wrapValue: true,
                            ),
                            SizedBox(height: 8.h),
                            SummaryRow(
                              label: 'Payment',
                              value: order.paymentMethod,
                              wrapValue: true,
                            ),
                            SizedBox(height: 8.h),
                            SummaryRow(
                              label: 'Est. Delivery',
                              value: _formatDate(order.estimatedDelivery),
                              wrapValue: true,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(vertical: 12.h),
                              child: const Divider(),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Paid (${order.totalItemCount} items)',
                                  style: AppTextStyles.titleMedium,
                                ),
                                Text(
                                  AppFormatters.formatCurrency(order.total),
                                  style: AppTextStyles.titleLarge.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16.h),

                      // Mini items preview
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(14.r),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(18.r),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ordered Items',
                              style: AppTextStyles.labelLarge,
                            ),
                            SizedBox(height: 10.h),
                            ...order.items
                                .take(4)
                                .map(
                                  (item) => Padding(
                                    padding: EdgeInsets.only(bottom: 8.h),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 42.r,
                                          height: 42.r,
                                          padding: EdgeInsets.all(4.r),
                                          decoration: BoxDecoration(
                                            color: AppColors.productImageBg,
                                            borderRadius: BorderRadius.circular(
                                              8.r,
                                            ),
                                          ),
                                          child: ProductNetworkImage(
                                            imageUrl: item.product.image,
                                            showLoadingIndicator: false,
                                            errorIconSize: 16.sp,
                                          ),
                                        ),
                                        SizedBox(width: 10.w),
                                        Expanded(
                                          child: Text(
                                            item.product.title,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: AppTextStyles.bodySmall
                                                .copyWith(
                                                  color: AppColors.textPrimary,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                        ),
                                        SizedBox(width: 8.w),
                                        Text(
                                          'x${item.quantity}',
                                          style: AppTextStyles.labelSmall,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 14.h),
              Row(
                children: [
                  SizedBox(width: 12.w),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.charcoal,
                      ),
                      onPressed: () => context.goToHome(),
                      child: const Text('Continue Shopping'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
