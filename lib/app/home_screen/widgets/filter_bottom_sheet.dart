import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../constants/constants.dart';
import '../state.dart';

/// Displays the filter bottom sheet for quick chip filtering & resetting.
Future<void> showProductFilterSheet({
  required BuildContext context,
  required ProductFilterChip selectedChip,
  required ValueChanged<ProductFilterChip> onChipSelected,
  required VoidCallback onResetAll,
}) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
    ),
    builder: (ctx) {
      return Padding(
        padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text('Filter Products', style: AppTextStyles.titleLarge),
            SizedBox(height: 12.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: ProductFilterChip.values.map((chip) {
                final label = switch (chip) {
                  ProductFilterChip.all => 'All Items',
                  ProductFilterChip.topRated => 'Top Rated (4.0+)',
                  ProductFilterChip.under50 => 'Under \$50',
                  ProductFilterChip.bestValue => 'Best Value',
                };
                final selected = selectedChip == chip;
                return ChoiceChip(
                  label: Text(label),
                  selected: selected,
                  selectedColor: AppColors.primary,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) {
                    onChipSelected(chip);
                    Navigator.pop(ctx);
                  },
                );
              }).toList(),
            ),
            SizedBox(height: 18.h),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      onResetAll();
                      Navigator.pop(ctx);
                    },
                    child: const Text('Reset All'),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: const Text('Apply'),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
