import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/constants.dart';
import '../../models/order.dart';
import '../../provider/order_history_provider.dart';
import '../../routes/routes.dart';
import '../cart_screen/provider.dart';
import '../home_screen/provider.dart';
import '../login_screen/provider.dart';

/// Rich Account tab matching the coral-and-charcoal design system.
/// Every metric, order receipt, and action is live with zero dead buttons.
class AccountView extends ConsumerWidget {
  const AccountView({super.key});

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'G';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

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

  Future<void> _confirmLogout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Text('Log Out?', style: AppTextStyles.titleLarge),
        content: Text(
          'You will return to the demo sign-in screen. Your session cart and orders remain until cleared.',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              'Cancel',
              style: AppTextStyles.labelLarge
                  .copyWith(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: Size(100.w, 40.h),
              backgroundColor: AppColors.error,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      context.goToLogin();
    }
  }

  void _showAboutDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Row(
          children: [
            Image.asset(
              AppImages.logo,
              width: 30.r,
              height: 30.r,
              fit: BoxFit.contain,
            ),
            SizedBox(width: 10.w),
            Text(AppConstants.appName, style: AppTextStyles.titleLarge),
          ],
        ),
        content: Text(
          'Version 1.0.0\n\nFlutter e-commerce demo built with Riverpod code generation, Dio, GoRouter, and ScreenUtil.\n\nProduct catalog powered by FakeStore API.',
          style: AppTextStyles.bodyMedium,
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: Size(90.w, 40.h)),
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _applyDemoPromo(BuildContext context, WidgetRef ref) {
    final cartState = ref.read(cartControllerProvider);
    if (cartState.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            backgroundColor: AppColors.charcoal,
            content: Text(
              'Add an item to your cart, then use code ${AppConstants.demoPromoCode} for 10% off!',
              style: AppTextStyles.bodySmall.copyWith(color: Colors.white),
            ),
            action: SnackBarAction(
              label: 'SHOP',
              textColor: AppColors.primary,
              onPressed: () => context.goToHome(),
            ),
          ),
        );
      return;
    }

    ref
        .read(cartControllerProvider.notifier)
        .applyPromoCode(AppConstants.demoPromoCode);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: AppColors.charcoal,
          content: Text(
            'Promo ${AppConstants.demoPromoCode} applied — 10% off your cart!',
            style: AppTextStyles.bodySmall.copyWith(color: Colors.white),
          ),
          action: SnackBarAction(
            label: 'VIEW CART',
            textColor: AppColors.primary,
            onPressed: () => context.goToCart(),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loginState = ref.watch(loginControllerProvider);
    final homeState = ref.watch(homeControllerProvider);
    final cartState = ref.watch(cartControllerProvider);
    final orders = ref.watch(orderHistoryProvider);

    final displayName =
        loginState.username.isEmpty ? 'Guest Shopper' : loginState.username;
    final topPad = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Coral gradient profile header (matches Home header)
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal.w,
                topPad + 16.h,
                AppSpacing.screenHorizontal.w,
                46.h,
              ),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(28.r),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 64.r,
                    height: 64.r,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        _initials(displayName),
                        style: AppTextStyles.headline.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.titleLarge.copyWith(
                            color: Colors.white,
                            fontSize: 20.sp,
                          ),
                        ),
                        SizedBox(height: 3.h),
                        Text(
                          '${AppConstants.appName} Member • Demo Mode',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.white.withValues(alpha: 0.88),
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 3.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusFull.r),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.verified_rounded,
                                size: 12.sp,
                                color: Colors.white,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                'Demo Account',
                                style: AppTextStyles.labelSmall.copyWith(
                                  color: Colors.white,
                                  fontSize: 10.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Overlapping 3-stat card
            Transform.translate(
              offset: Offset(0, -28.h),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal.w,
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 14.h,
                    horizontal: 8.w,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(color: AppColors.border),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _StatTile(
                          icon: Icons.receipt_long_rounded,
                          value: '${orders.length}',
                          label: 'Orders',
                          onTap: () => orders.isNotEmpty
                              ? context.goToOrderConfirmation(orders.first)
                              : context.goToHome(),
                        ),
                      ),
                      _VerticalDivider(),
                      Expanded(
                        child: _StatTile(
                          icon: Icons.favorite_rounded,
                          value: '${homeState.wishlistIds.length}',
                          label: 'Saved',
                          onTap: () => context.goToWishlist(),
                        ),
                      ),
                      _VerticalDivider(),
                      Expanded(
                        child: _StatTile(
                          icon: Icons.shopping_cart_rounded,
                          value: '${cartState.totalQuantity}',
                          label: 'In Cart',
                          onTap: () => context.goToCart(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Main content body
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenHorizontal.w,
                0,
                AppSpacing.screenHorizontal.w,
                24.h,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Promo banner card
                  InkWell(
                    onTap: () => _applyDemoPromo(context, ref),
                    borderRadius: BorderRadius.circular(18.r),
                    child: Container(
                      padding: EdgeInsets.all(14.r),
                      decoration: BoxDecoration(
                        color: AppColors.charcoal,
                        borderRadius: BorderRadius.circular(18.r),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 42.r,
                            height: 42.r,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Icon(
                              Icons.local_offer_rounded,
                              color: AppColors.primary,
                              size: 21.sp,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Member Reward: 10% OFF',
                                  style: AppTextStyles.labelLarge.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'Tap to apply code ${AppConstants.demoPromoCode} to cart',
                                  style: AppTextStyles.bodySmall.copyWith(
                                    color: Colors.white.withValues(alpha: 0.72),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10.w,
                              vertical: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusFull.r),
                            ),
                            child: Text(
                              cartState.promoApplied ? 'Applied' : 'Apply',
                              style: AppTextStyles.labelSmall.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),

                  // Recent Orders section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Recent Orders', style: AppTextStyles.titleMedium),
                      if (orders.isNotEmpty)
                        Text(
                          '${orders.length} placed',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  if (orders.isEmpty)
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16.r),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(18.r),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 44.r,
                            height: 44.r,
                            decoration: const BoxDecoration(
                              color: AppColors.primarySoft,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.shopping_bag_outlined,
                              color: AppColors.primary,
                              size: 22.sp,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'No orders yet',
                                  style: AppTextStyles.labelLarge,
                                ),
                                Text(
                                  'Completed demo orders will appear here.',
                                  style: AppTextStyles.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () => context.goToHome(),
                            child: const Text('Shop'),
                          ),
                        ],
                      ),
                    )
                  else
                    Column(
                      children: orders
                          .take(3)
                          .map(
                            (order) => Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: _OrderHistoryCard(
                                order: order,
                                dateLabel: _formatDate(order.createdAt),
                                onTap: () =>
                                    context.goToOrderConfirmation(order),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  SizedBox(height: 18.h),

                  // Quick Shopping menu
                  Text('Shopping', style: AppTextStyles.titleMedium),
                  SizedBox(height: 10.h),
                  _MenuCard(
                    children: [
                      _MenuRow(
                        icon: Icons.favorite_border_rounded,
                        title: 'Saved Items',
                        subtitle:
                            '${homeState.wishlistIds.length} products saved',
                        onTap: () => context.goToWishlist(),
                      ),
                      const Divider(),
                      _MenuRow(
                        icon: Icons.shopping_cart_outlined,
                        title: 'My Cart',
                        subtitle: cartState.isEmpty
                            ? 'Your cart is empty'
                            : '${cartState.totalQuantity} items • ${AppFormatters.formatCurrency(cartState.total)}',
                        onTap: () => context.goToCart(),
                      ),
                      const Divider(),
                      _MenuRow(
                        icon: Icons.receipt_long_outlined,
                        title: 'Checkout',
                        subtitle: 'Place a demo order with form validation',
                        onTap: () => cartState.isEmpty
                            ? context.goToCart()
                            : context.pushCheckout(),
                      ),
                    ],
                  ),
                  SizedBox(height: 18.h),

                  // App & Data menu
                  Text('App & Info', style: AppTextStyles.titleMedium),
                  SizedBox(height: 10.h),
                  _MenuCard(
                    children: [
                      _MenuRow(
                        icon: Icons.info_outline_rounded,
                        title: 'About ${AppConstants.appName}',
                        subtitle: 'Version 1.0.0 • FakeStore API demo',
                        onTap: () => _showAboutDialog(context),
                      ),
                      if (!cartState.isEmpty) ...[
                        const Divider(),
                        _MenuRow(
                          icon: Icons.remove_shopping_cart_outlined,
                          title: 'Clear Cart',
                          subtitle: 'Remove all items from your cart',
                          iconColor: AppColors.error,
                          onTap: () => ref
                              .read(cartControllerProvider.notifier)
                              .clearCart(),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: 20.h),

                  // Explicit Log Out button
                  OutlinedButton.icon(
                    onPressed: () => _confirmLogout(context, ref),
                    style: OutlinedButton.styleFrom(
                      minimumSize:
                          Size(double.infinity, AppSpacing.buttonHeight.h),
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                    ),
                    icon: Icon(Icons.logout_rounded, size: 18.sp),
                    label: const Text('Log Out'),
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

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.value,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String value;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Column(
          children: [
            Icon(icon, size: 20.sp, color: AppColors.primary),
            SizedBox(height: 4.h),
            Text(value, style: AppTextStyles.titleLarge),
            Text(label, style: AppTextStyles.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 40.h,
      color: AppColors.divider,
    );
  }
}

class _OrderHistoryCard extends StatelessWidget {
  const _OrderHistoryCard({
    required this.order,
    required this.dateLabel,
    required this.onTap,
  });

  final PlacedOrder order;
  final String dateLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(14.r),
          child: Row(
            children: [
              Container(
                width: 44.r,
                height: 44.r,
                decoration: BoxDecoration(
                  color: AppColors.successSoft,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(
                  Icons.check_circle_outline_rounded,
                  color: AppColors.success,
                  size: 22.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(order.orderId, style: AppTextStyles.labelLarge),
                    Text(
                      '$dateLabel • ${order.totalItemCount} items',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    AppFormatters.formatCurrency(order.total),
                    style: AppTextStyles.price.copyWith(fontSize: 14.5.sp),
                  ),
                  Text(
                    'Confirmed',
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.success,
                      fontSize: 10.sp,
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

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Column(children: children),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.iconColor = AppColors.charcoal,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 40.r,
        height: 40.r,
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Icon(icon, size: 20.sp, color: iconColor),
      ),
      title: Text(title, style: AppTextStyles.labelLarge),
      subtitle: Text(subtitle, style: AppTextStyles.bodySmall),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: AppColors.textSecondary,
        size: 20.sp,
      ),
    );
  }
}
