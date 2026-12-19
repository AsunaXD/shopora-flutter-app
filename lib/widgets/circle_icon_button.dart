import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/constants.dart';

/// Reusable circular elevated icon button (used for Back / Wishlist overlays).
class AppCircleIconButton extends StatelessWidget {
  const AppCircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size,
    this.iconSize,
    this.iconColor = AppColors.textPrimary,
    this.backgroundColor = AppColors.surface,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double? size;
  final double? iconSize;
  final Color iconColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final dim = size ?? 40.r;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
      child: Container(
        width: dim,
        height: dim,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
            ),
          ],
        ),
        child: Icon(icon, size: iconSize ?? 20.sp, color: iconColor),
      ),
    );
  }
}
