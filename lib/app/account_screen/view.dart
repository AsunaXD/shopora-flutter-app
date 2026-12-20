import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/constants.dart';
import '../../routes/routes.dart';
import 'provider.dart';
import 'widgets/account_header.dart';
import 'widgets/account_menu_card.dart';
import 'widgets/account_stats_card.dart';
import 'widgets/order_history_card.dart';

/// Pure UI Account tab composed from focused widgets and wired to [accountControllerProvider].
class AccountView extends ConsumerWidget {
  const AccountView({super.key});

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
      ref.read(accountControllerProvider.notifier).logout();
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
    final result =
        ref.read(accountControllerProvider.notifier).applyMemberPromo();
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();

    if (result == PromoApplyResult.emptyCart) {
      messenger.showSnackBar(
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

    messenger.showSnackBar(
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
    final account = ref.watch(accountControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            AccountHeader(
              displayName: account.displayName,
              initials: account.initials,
            ),
            AccountStatsCard(
              ordersCount: account.ordersCount,
              wishlistCount: account.wishlistCount,
              cartCount: account.cartCount,
              onOrdersTap: () => account.recentOrders.isNotEmpty
                  ? context.goToOrderConfirmation(account.recentOrders.first)
                  : context.goToHome(),
              onWishlistTap: () => context.goToWishlist(),
              onCartTap: () => context.goToCart(),
            ),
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
                  _PromoRewardBanner(
                    promoApplied: account.promoApplied,
                    onTap: () => _applyDemoPromo(context, ref),
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Recent Orders', style: AppTextStyles.titleMedium),
                      if (account.ordersCount > 0)
                        Text(
                          '${account.ordersCount} placed',
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  if (account.recentOrders.isEmpty)
                    _EmptyOrdersBanner(onShopTap: () => context.goToHome())
                  else
                    Column(
                      children: account.recentOrders
                          .map(
                            (order) => Padding(
                              padding: EdgeInsets.only(bottom: 10.h),
                              child: OrderHistoryCard(
                                order: order,
                                dateLabel:
                                    AppFormatters.formatDate(order.createdAt),
                                onTap: () =>
                                    context.goToOrderConfirmation(order),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  SizedBox(height: 18.h),
                  Text('Shopping', style: AppTextStyles.titleMedium),
                  SizedBox(height: 10.h),
                  AccountMenuCard(
                    children: [
                      AccountMenuRow(
                        icon: Icons.favorite_border_rounded,
                        title: 'Saved Items',
                        subtitle: '${account.wishlistCount} products saved',
                        onTap: () => context.goToWishlist(),
                      ),
                      const Divider(),
                      AccountMenuRow(
                        icon: Icons.shopping_cart_outlined,
                        title: 'My Cart',
                        subtitle: account.isCartEmpty
                            ? 'Your cart is empty'
                            : '${account.cartCount} items • ${AppFormatters.formatCurrency(account.cartTotal)}',
                        onTap: () => context.goToCart(),
                      ),
                      const Divider(),
                      AccountMenuRow(
                        icon: Icons.receipt_long_outlined,
                        title: 'Checkout',
                        subtitle: 'Place a demo order with form validation',
                        onTap: () => account.isCartEmpty
                            ? context.goToCart()
                            : context.pushCheckout(),
                      ),
                    ],
                  ),
                  SizedBox(height: 18.h),
                  Text('App & Info', style: AppTextStyles.titleMedium),
                  SizedBox(height: 10.h),
                  AccountMenuCard(
                    children: [
                      AccountMenuRow(
                        icon: Icons.info_outline_rounded,
                        title: 'About ${AppConstants.appName}',
                        subtitle: 'Version 1.0.0 • FakeStore API demo',
                        onTap: () => _showAboutDialog(context),
                      ),
                      if (!account.isCartEmpty) ...[
                        const Divider(),
                        AccountMenuRow(
                          icon: Icons.remove_shopping_cart_outlined,
                          title: 'Clear Cart',
                          subtitle: 'Remove all items from your cart',
                          iconColor: AppColors.error,
                          onTap: () => ref
                              .read(accountControllerProvider.notifier)
                              .clearCart(),
                        ),
                      ],
                    ],
                  ),
                  SizedBox(height: 20.h),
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

class _PromoRewardBanner extends StatelessWidget {
  const _PromoRewardBanner({
    required this.promoApplied,
    required this.onTap,
  });

  final bool promoApplied;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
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
                    style:
                        AppTextStyles.labelLarge.copyWith(color: Colors.white),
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
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
              ),
              child: Text(
                promoApplied ? 'Applied' : 'Apply',
                style: AppTextStyles.labelSmall.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyOrdersBanner extends StatelessWidget {
  const _EmptyOrdersBanner({required this.onShopTap});

  final VoidCallback onShopTap;

  @override
  Widget build(BuildContext context) {
    return Container(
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
                Text('No orders yet', style: AppTextStyles.labelLarge),
                Text(
                  'Completed demo orders will appear here.',
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
          ),
          TextButton(onPressed: onShopTap, child: const Text('Shop')),
        ],
      ),
    );
  }
}
