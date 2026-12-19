import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/constants.dart';

/// Reusable `- qty +` pill stepper used in Product Details and Cart.
class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    this.showDeleteAtOne = false,
    this.filledButtons = false,
    this.backgroundColor,
    this.borderColor,
  });

  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final bool showDeleteAtOne;
  final bool filledButtons;
  final Color? backgroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final isDelete = showDeleteAtOne && quantity == 1;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
        border: borderColor != null ? Border.all(color: borderColor!) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepperButton(
            icon: isDelete ? Icons.delete_outline_rounded : Icons.remove_rounded,
            iconColor: isDelete ? AppColors.error : AppColors.textPrimary,
            bgColor: filledButtons ? AppColors.surface : Colors.transparent,
            onTap: onDecrement,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 11.w),
            child: Text(
              '$quantity',
              style: AppTextStyles.labelLarge,
            ),
          ),
          _StepperButton(
            icon: Icons.add_rounded,
            iconColor: filledButtons ? Colors.white : AppColors.textPrimary,
            bgColor: filledButtons ? AppColors.primary : Colors.transparent,
            onTap: onIncrement,
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
      child: Container(
        width: 28.r,
        height: 28.r,
        decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
        child: Icon(icon, size: 15.sp, color: iconColor),
      ),
    );
  }
}
