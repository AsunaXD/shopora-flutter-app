import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../constants/constants.dart';
import '../../routes/routes.dart';
import '../../widgets/widgets.dart';
import '../cart_screen/provider.dart';
import '../login_screen/provider.dart';
import 'provider.dart';
import 'widgets/category_strip.dart';
import 'widgets/filter_bottom_sheet.dart';
import 'widgets/home_header.dart';
import 'widgets/product_card.dart';
import 'widgets/promo_banner_carousel.dart';

/// Product listing screen composed from focused, reusable widgets.
class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  ConsumerState<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {
  final _searchController = TextEditingController();
  final _bannerController = PageController(viewportFraction: 0.90);
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    _bannerController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 220) {
      ref.read(homeControllerProvider.notifier).loadMoreProducts();
    }
  }

  void _quickAddToCart(Product product) {
    ref.read(cartControllerProvider.notifier).addProduct(
          product,
          selectedSize: product.isClothing ? 'M' : null,
        );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: AppColors.charcoal,
          content: Text(
            'Added to cart: ${product.title}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bodySmall.copyWith(color: Colors.white),
          ),
          action: SnackBarAction(
            label: 'VIEW CART',
            textColor: AppColors.primary,
            onPressed: () => context.pushCart(),
          ),
        ),
      );
  }

  void _clearAllFilters() {
    _searchController.clear();
    ref.read(homeControllerProvider.notifier).clearFilters();
  }

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeControllerProvider);
    final cartState = ref.watch(cartControllerProvider);
    final loginState = ref.watch(loginControllerProvider);
    final homeNotifier = ref.read(homeControllerProvider.notifier);
    final totalFiltered = homeState.filteredProducts.length;
    final products = homeState.visibleProducts;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: homeNotifier.loadProducts,
        child: CustomScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: HomeHeader(
                username: loginState.username,
                cartCount: cartState.totalQuantity,
                wishlistCount: homeState.wishlistIds.length,
                searchController: _searchController,
                hasSearchText: homeState.searchQuery.isNotEmpty,
                onSearchChanged: homeNotifier.updateSearchQuery,
                onClearSearch: () {
                  _searchController.clear();
                  homeNotifier.updateSearchQuery('');
                },
                onCartTap: () => context.pushCart(),
                onWishlistTap: () => context.pushWishlist(),
                onFilterTap: () => showProductFilterSheet(
                  context: context,
                  selectedChip: homeState.selectedChip,
                  onChipSelected: homeNotifier.selectFilterChip,
                  onResetAll: _clearAllFilters,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: PromoBannerCarousel(
                controller: _bannerController,
                activeIndex: homeState.activeBannerIndex,
                onPageChanged: homeNotifier.setBannerIndex,
                onBannerTap: homeNotifier.selectFilterChip,
                onSeeAllTap: _clearAllFilters,
              ),
            ),
            SliverToBoxAdapter(
              child: CategoryStrip(
                selectedCategory: homeState.selectedCategory,
                onSelected: homeNotifier.selectCategory,
                onReset: () => homeNotifier.selectCategory('all'),
              ),
            ),
            SliverToBoxAdapter(
              child: _PopularHeader(
                itemCount:
                    homeState.status == HomeStatus.loaded ? totalFiltered : null,
                selectedChip: homeState.selectedChip,
                onChipSelected: homeNotifier.selectFilterChip,
              ),
            ),
            if (homeState.isLoading)
              SliverPadding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenHorizontal.w),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (_, _) => const ProductCardSkeleton(),
                    childCount: 6,
                  ),
                  gridDelegate: _productGridDelegate(),
                ),
              )
            else if (homeState.hasError)
              SliverToBoxAdapter(
                child: EmptyStateView(
                  icon: Icons.wifi_off_rounded,
                  title: 'Could not load products',
                  subtitle: homeState.errorMessage ??
                      'Please check your connection and try again.',
                  actionLabel: 'Try Again',
                  onAction: homeNotifier.loadProducts,
                ),
              )
            else if (products.isEmpty)
              SliverToBoxAdapter(
                child: EmptyStateView(
                  icon: Icons.search_off_rounded,
                  title: 'No matching products',
                  subtitle:
                      'Try clearing your search or choosing another category.',
                  actionLabel: 'Clear Filters',
                  useOutlinedButton: true,
                  onAction: _clearAllFilters,
                ),
              )
            else
              SliverPadding(
                padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenHorizontal.w),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final product = products[index];
                      return ProductCard(
                        product: product,
                        isWishlisted: homeState.isWishlisted(product.id),
                        onTap: () => context.pushProductDetail(product),
                        onToggleWishlist: () =>
                            homeNotifier.toggleWishlist(product.id),
                        onAddToCart: () => _quickAddToCart(product),
                      );
                    },
                    childCount: products.length,
                  ),
                  gridDelegate: _productGridDelegate(),
                ),
              ),
            if (homeState.isLoadingMore || homeState.hasMoreProducts)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 18.h),
                  child: Center(
                    child: homeState.isLoadingMore
                        ? SizedBox(
                            width: 24.r,
                            height: 24.r,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: AppColors.primary,
                            ),
                          )
                        : Text(
                            'Scroll to load more (${products.length}/$totalFiltered)',
                            style: AppTextStyles.bodySmall,
                          ),
                  ),
                ),
              ),
            SliverToBoxAdapter(child: SizedBox(height: 24.h)),
          ],
        ),
      ),
    );
  }

  SliverGridDelegateWithFixedCrossAxisCount _productGridDelegate() {
    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 14.h,
      crossAxisSpacing: 12.w,
      childAspectRatio: 0.67,
    );
  }
}

class _PopularHeader extends StatelessWidget {
  const _PopularHeader({
    required this.itemCount,
    required this.selectedChip,
    required this.onChipSelected,
  });

  final int? itemCount;
  final ProductFilterChip selectedChip;
  final ValueChanged<ProductFilterChip> onChipSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 12.h, bottom: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding:
                EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Popular Products', style: AppTextStyles.titleLarge),
                if (itemCount != null)
                  Text(
                    '$itemCount items',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
          SizedBox(
            height: 36.h,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal.w),
              children: [
                _chip('All', ProductFilterChip.all),
                SizedBox(width: 8.w),
                _chip('Top Rated ★', ProductFilterChip.topRated),
                SizedBox(width: 8.w),
                _chip('Under \$50', ProductFilterChip.under50),
                SizedBox(width: 8.w),
                _chip('Best Value', ProductFilterChip.bestValue),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String label, ProductFilterChip value) {
    final selected = selectedChip == value;
    return GestureDetector(
      onTap: () => onChipSelected(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 7.h),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: selected ? Colors.white : AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 12.sp,
            ),
          ),
        ),
      ),
    );
  }
}
