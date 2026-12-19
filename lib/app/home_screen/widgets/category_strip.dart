import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../constants/constants.dart';

class _CategoryItem {
  const _CategoryItem({
    required this.id,
    required this.label,
    required this.icon,
    required this.bgColor,
  });

  final String id;
  final String label;
  final IconData icon;
  final Color bgColor;
}

/// Circular category icon strip mapping directly to FakeStore API categories.
class CategoryStrip extends StatelessWidget {
  const CategoryStrip({
    super.key,
    required this.selectedCategory,
    required this.onSelected,
    required this.onReset,
  });

  final String selectedCategory;
  final ValueChanged<String> onSelected;
  final VoidCallback onReset;

  static const _categories = <_CategoryItem>[
    _CategoryItem(
      id: 'all',
      label: 'All',
      icon: Icons.grid_view_rounded,
      bgColor: AppColors.chipAll,
    ),
    _CategoryItem(
      id: "men's clothing",
      label: "Men's",
      icon: Icons.checkroom_rounded,
      bgColor: AppColors.chipMen,
    ),
    _CategoryItem(
      id: "women's clothing",
      label: "Women's",
      icon: Icons.style_rounded,
      bgColor: AppColors.chipWomen,
    ),
    _CategoryItem(
      id: 'jewelery',
      label: 'Jewelry',
      icon: Icons.diamond_outlined,
      bgColor: AppColors.chipJewelry,
    ),
    _CategoryItem(
      id: 'electronics',
      label: 'Tech',
      icon: Icons.devices_other_rounded,
      bgColor: AppColors.chipElectronics,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 16.h),
      child: Column(
        children: [
          Padding(
            padding:
                EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Category', style: AppTextStyles.titleLarge),
                TextButton(onPressed: onReset, child: const Text('Reset')),
              ],
            ),
          ),
          SizedBox(height: 6.h),
          SizedBox(
            height: 86.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal.w),
              itemCount: _categories.length,
              separatorBuilder: (_, _) => SizedBox(width: 14.w),
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final selected = selectedCategory == cat.id;
                return GestureDetector(
                  onTap: () => onSelected(cat.id),
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 58.r,
                        height: 58.r,
                        decoration: BoxDecoration(
                          color: selected ? AppColors.primary : cat.bgColor,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selected
                                ? AppColors.primary
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          cat.icon,
                          size: 26.sp,
                          color: selected ? Colors.white : AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        cat.label,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: selected
                              ? AppColors.primary
                              : AppColors.textPrimary,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
