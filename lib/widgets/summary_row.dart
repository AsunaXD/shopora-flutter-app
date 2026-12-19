import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/constants.dart';

/// Reusable label / value row used in Cart, Checkout, and Order Confirmation.
class SummaryRow extends StatelessWidget {
  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.bold = false,
    this.valueColor,
    this.wrapValue = false,
  });

  final String label;
  final String value;
  final bool bold;
  final Color? valueColor;
  final bool wrapValue;

  @override
  Widget build(BuildContext context) {
    final valueText = Text(
      value,
      textAlign: wrapValue ? TextAlign.end : TextAlign.start,
      style: bold
          ? AppTextStyles.titleLarge.copyWith(color: valueColor)
          : AppTextStyles.labelLarge.copyWith(
              color: valueColor ?? AppColors.textPrimary,
            ),
    );

    return Row(
      crossAxisAlignment:
          wrapValue ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: bold
              ? AppTextStyles.titleMedium
              : AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
        ),
        if (wrapValue) ...[
          SizedBox(width: 16.w),
          Expanded(child: valueText),
        ] else
          valueText,
      ],
    );
  }
}
