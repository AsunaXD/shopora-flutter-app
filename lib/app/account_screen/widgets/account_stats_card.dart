import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../constants/constants.dart';

/// Overlapping 3-column summary card for Orders, Saved, and Cart counts.
class AccountStatsCard extends StatelessWidget {
  const AccountStatsCard({
    super.key,
    required this.ordersCount,
    required this.wishlistCount,
    required this.cartCount,
    required this.onOrdersTap,
    required this.onWishlistTap,
    required this.onCartTap,
  });

  final int ordersCount;
  final int wishlistCount;
  final int cartCount;
  final VoidCallback onOrdersTap;
  final VoidCallback onWishlistTap;
  final VoidCallback onCartTap;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, -28.h),
      child: Padding(
        padding:
            EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal.w),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 8.w),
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
                  value: '$ordersCount',
                  label: 'Orders',
                  onTap: onOrdersTap,
                ),
              ),
              Container(width: 1, height: 40.h, color: AppColors.divider),
              Expanded(
                child: _StatTile(
                  icon: Icons.favorite_rounded,
                  value: '$wishlistCount',
                  label: 'Saved',
                  onTap: onWishlistTap,
                ),
              ),
              Container(width: 1, height: 40.h, color: AppColors.divider),
              Expanded(
                child: _StatTile(
                  icon: Icons.shopping_cart_rounded,
                  value: '$cartCount',
                  label: 'In Cart',
                  onTap: onCartTap,
                ),
              ),
            ],
          ),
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
