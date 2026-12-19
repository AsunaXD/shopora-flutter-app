import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/constants.dart';
import '../../routes/routes.dart';
import '../../widgets/widgets.dart';
import '../cart_screen/provider.dart';
import '../home_screen/provider.dart';
import 'provider.dart';

/// Product Details screen replicating Image 1's hero image + floating actions,
/// thumbnail strip feel, size/color selectors, and pinned Total + Add to Cart bar.
class ProductDetailView extends ConsumerWidget {
  const ProductDetailView({
    super.key,
    required this.product,
  });

  final Product product;

  static const _sizes = ['S', 'M', 'L', 'XL', 'XXL'];
  static const _colorOptions = <_ColorSwatch>[
    _ColorSwatch(name: 'Coral', color: Color(0xFFF24B4B)),
    _ColorSwatch(name: 'Sand', color: Color(0xFFD6B59C)),
    _ColorSwatch(name: 'Charcoal', color: Color(0xFF1F2937)),
    _ColorSwatch(name: 'Brown', color: Color(0xFF92400E)),
    _ColorSwatch(name: 'Slate', color: Color(0xFF64748B)),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailState = ref.watch(productDetailControllerProvider(product.id));
    final homeState = ref.watch(homeControllerProvider);
    final isWishlisted = homeState.isWishlisted(product.id);
    final selectedColor = _colorOptions[
        detailState.selectedColorIndex.clamp(0, _colorOptions.length - 1)];
    final totalPrice = product.price * detailState.quantity;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero image container (Image 1 style)
                  Container(
                    width: double.infinity,
                    color: AppColors.productImageBg,
                    padding: EdgeInsets.only(
                      top: MediaQuery.paddingOf(context).top + 8.h,
                      bottom: 18.h,
                    ),
                    child: Column(
                      children: [
                        // Top bar overlay
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.screenHorizontal.w,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              AppCircleIconButton(
                                icon: Icons.arrow_back_rounded,
                                onTap: () => Navigator.of(context).pop(),
                              ),
                              Text(
                                'Product Details',
                                style: AppTextStyles.titleMedium,
                              ),
                              AppCircleIconButton(
                                icon: isWishlisted
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                iconColor: isWishlisted
                                    ? AppColors.primary
                                    : AppColors.textPrimary,
                                onTap: () => ref
                                    .read(homeControllerProvider.notifier)
                                    .toggleWishlist(product.id),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 12.h),
                        SizedBox(
                          height: 250.h,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 28.w),
                            child: ProductNetworkImage(
                              imageUrl: product.image,
                              errorIconSize: 48.sp,
                            ),
                          ),
                        ),
                        SizedBox(height: 14.h),
                        // Preview thumbnail strip (Image 1 nod)
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Container(
                            padding: EdgeInsets.all(6.r),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(14.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.05),
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _MiniThumb(imageUrl: product.image, selected: true),
                                SizedBox(width: 6.w),
                                _MiniThumb(
                                  imageUrl: product.image,
                                  opacity: 0.72,
                                ),
                                SizedBox(width: 6.w),
                                _MiniThumb(
                                  imageUrl: product.image,
                                  opacity: 0.55,
                                ),
                                SizedBox(width: 6.w),
                                Container(
                                  width: 44.r,
                                  height: 44.r,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '+${product.rating.count}',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Details section
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.screenHorizontal.w,
                      18.h,
                      AppSpacing.screenHorizontal.w,
                      24.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 4.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primarySoft,
                                borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusFull.r),
                              ),
                              child: Text(
                                product.displayCategory,
                                style: AppTextStyles.labelSmall.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  size: 18.sp,
                                  color: AppColors.star,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  product.rating.rate.toStringAsFixed(1),
                                  style: AppTextStyles.labelLarge,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  '(${product.rating.count} reviews)',
                                  style: AppTextStyles.bodySmall,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        Text(product.title, style: AppTextStyles.headline),
                        SizedBox(height: 14.h),
                        Text('Product Details', style: AppTextStyles.titleMedium),
                        SizedBox(height: 6.h),
                        Text(
                          product.description,
                          maxLines: detailState.descriptionExpanded ? 20 : 3,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodyMedium,
                        ),
                        GestureDetector(
                          onTap: () => ref
                              .read(productDetailControllerProvider(product.id)
                                  .notifier)
                              .toggleDescription(),
                          child: Padding(
                            padding: EdgeInsets.only(top: 4.h),
                            child: Text(
                              detailState.descriptionExpanded
                                  ? 'Read less'
                                  : 'Read more',
                              style: AppTextStyles.labelLarge.copyWith(
                                color: AppColors.primary,
                                fontSize: 13.sp,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 18.h),

                        // Size selector (for clothing)
                        if (product.isClothing) ...[
                          Text('Select Size', style: AppTextStyles.titleMedium),
                          SizedBox(height: 10.h),
                          Wrap(
                            spacing: 10.w,
                            runSpacing: 8.h,
                            children: _sizes.map((size) {
                              final selected = detailState.selectedSize == size;
                              return GestureDetector(
                                onTap: () => ref
                                    .read(productDetailControllerProvider(
                                            product.id)
                                        .notifier)
                                    .selectSize(size),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 160),
                                  width: 50.w,
                                  height: 40.h,
                                  decoration: BoxDecoration(
                                    color: selected
                                        ? AppColors.primary
                                        : AppColors.surface,
                                    borderRadius: BorderRadius.circular(10.r),
                                    border: Border.all(
                                      color: selected
                                          ? AppColors.primary
                                          : AppColors.border,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      size,
                                      style: AppTextStyles.labelLarge.copyWith(
                                        color: selected
                                            ? Colors.white
                                            : AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          SizedBox(height: 18.h),
                        ],

                        // Color selector (Image 1 & 5)
                        RichText(
                          text: TextSpan(
                            style: AppTextStyles.titleMedium,
                            children: [
                              const TextSpan(text: 'Select Color : '),
                              TextSpan(
                                text: selectedColor.name,
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 10.h),
                        Row(
                          children:
                              List.generate(_colorOptions.length, (index) {
                            final swatch = _colorOptions[index];
                            final selected =
                                detailState.selectedColorIndex == index;
                            return GestureDetector(
                              onTap: () => ref
                                  .read(productDetailControllerProvider(
                                          product.id)
                                      .notifier)
                                  .selectColor(index),
                              child: Container(
                                margin: EdgeInsets.only(right: 12.w),
                                padding: EdgeInsets.all(2.5.r),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: selected
                                        ? swatch.color
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                child: Container(
                                  width: 28.r,
                                  height: 28.r,
                                  decoration: BoxDecoration(
                                    color: swatch.color,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                        SizedBox(height: 18.h),

                        // Quantity selector
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Quantity', style: AppTextStyles.titleMedium),
                            QuantityStepper(
                              quantity: detailState.quantity,
                              filledButtons: true,
                              backgroundColor: AppColors.surfaceVariant,
                              onDecrement: () => ref
                                  .read(productDetailControllerProvider(
                                          product.id)
                                      .notifier)
                                  .decrementQuantity(),
                              onIncrement: () => ref
                                  .read(productDetailControllerProvider(
                                          product.id)
                                      .notifier)
                                  .incrementQuantity(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Pinned bottom bar (Image 1)
          Container(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.screenHorizontal.w,
              12.h,
              AppSpacing.screenHorizontal.w,
              MediaQuery.paddingOf(context).bottom + 12.h,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.07),
                  blurRadius: 18,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Total Price', style: AppTextStyles.bodySmall),
                    Text(
                      AppFormatters.formatCurrency(totalPrice),
                      style: AppTextStyles.headline.copyWith(fontSize: 20.sp),
                    ),
                  ],
                ),
                SizedBox(width: 20.w),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ref.read(cartControllerProvider.notifier).addProduct(
                            product,
                            quantity: detailState.quantity,
                            selectedSize: product.isClothing
                                ? detailState.selectedSize
                                : null,
                            selectedColorName: selectedColor.name,
                          );
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            backgroundColor: AppColors.charcoal,
                            content: Text(
                              'Added ${detailState.quantity}x to your cart!',
                              style: AppTextStyles.bodySmall
                                  .copyWith(color: Colors.white),
                            ),
                            action: SnackBarAction(
                              label: 'GO TO CART',
                              textColor: AppColors.primary,
                              onPressed: () => context.pushCart(),
                            ),
                          ),
                        );
                    },
                    icon: Icon(Icons.shopping_bag_outlined, size: 18.sp),
                    label: const Text('Add to Cart'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ColorSwatch {
  const _ColorSwatch({required this.name, required this.color});
  final String name;
  final Color color;
}

class _MiniThumb extends StatelessWidget {
  const _MiniThumb({
    required this.imageUrl,
    this.selected = false,
    this.opacity = 1.0,
  });

  final String imageUrl;
  final bool selected;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: Container(
        width: 44.r,
        height: 44.r,
        padding: EdgeInsets.all(4.r),
        decoration: BoxDecoration(
          color: AppColors.productImageBg,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(
            color: selected ? AppColors.primary : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: ProductNetworkImage(
          imageUrl: imageUrl,
          showLoadingIndicator: false,
          errorIconSize: 16.sp,
        ),
      ),
    );
  }
}
