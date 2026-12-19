import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/constants.dart';
import '../../routes/routes.dart';
import '../../widgets/widgets.dart';
import '../cart_screen/provider.dart';
import '../home_screen/provider.dart';

/// Wishlist screen wired to HomeController's saved product IDs.
class WishlistView extends ConsumerWidget {
  const WishlistView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeControllerProvider);
    final items = homeState.wishlistProducts;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('Saved Items (${items.length})')),
      body: items.isEmpty
          ? const EmptyStateView(
              icon: Icons.favorite_border_rounded,
              title: 'Your wishlist is empty',
              subtitle:
                  'Tap the heart icon on any product to save it here.',
            )
          : ListView.separated(
              padding: EdgeInsets.all(AppSpacing.screenHorizontal.r),
              itemCount: items.length,
              separatorBuilder: (_, _) => SizedBox(height: 12.h),
              itemBuilder: (context, index) {
                final product = items[index];
                return InkWell(
                  onTap: () => context.pushProductDetail(product),
                  borderRadius: BorderRadius.circular(16.r),
                  child: Container(
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 76.r,
                          height: 76.r,
                          padding: EdgeInsets.all(8.r),
                          decoration: BoxDecoration(
                            color: AppColors.productImageBg,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: ProductNetworkImage(imageUrl: product.image),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.displayCategory,
                                style: AppTextStyles.labelSmall
                                    .copyWith(color: AppColors.textHint),
                              ),
                              SizedBox(height: 2.h),
                              Text(
                                product.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.labelLarge,
                              ),
                              SizedBox(height: 6.h),
                              Text(
                                AppFormatters.formatCurrency(product.price),
                                style: AppTextStyles.price,
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            IconButton(
                              onPressed: () => ref
                                  .read(homeControllerProvider.notifier)
                                  .toggleWishlist(product.id),
                              icon: const Icon(Icons.favorite_rounded,
                                  color: AppColors.primary),
                            ),
                            IconButton(
                              onPressed: () {
                                ref
                                    .read(cartControllerProvider.notifier)
                                    .addProduct(product);
                                ScaffoldMessenger.of(context)
                                  ..hideCurrentSnackBar()
                                  ..showSnackBar(
                                    SnackBar(
                                      backgroundColor: AppColors.charcoal,
                                      content: const Text('Added to cart'),
                                      action: SnackBarAction(
                                        label: 'VIEW',
                                        textColor: AppColors.primary,
                                        onPressed: () => context.pushCart(),
                                      ),
                                    ),
                                  );
                              },
                              icon: const Icon(
                                Icons.add_shopping_cart_rounded,
                                color: AppColors.charcoal,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
