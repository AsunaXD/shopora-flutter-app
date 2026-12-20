import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../models/product.dart';
import '../../provider/dio_client.dart';
import '../cart_screen/provider.dart';
import 'service.dart';
import 'state.dart';

export '../../models/product.dart';
export 'service.dart';
export 'state.dart';

part 'provider.g.dart';

@riverpod
HomeService homeService(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  return HomeService(dio);
}

/// Manages product catalog fetching, filtering, search, pagination, and wishlist.
@Riverpod(keepAlive: true)
class HomeController extends _$HomeController {
  @override
  HomeState build() {
    Future.microtask(loadProducts);
    return const HomeState(status: HomeStatus.loading);
  }

  HomeState _recompute({
    HomeStatus? status,
    List<Product>? products,
    String? searchQuery,
    String? selectedCategory,
    ProductFilterChip? selectedChip,
    Set<int>? wishlistIds,
    int? activeBannerIndex,
    int? visibleCount,
    bool? isLoadingMore,
    String? errorMessage,
    bool clearError = false,
  }) {
    final nextProducts = products ?? state.products;
    final nextQuery = searchQuery ?? state.searchQuery;
    final nextCategory = selectedCategory ?? state.selectedCategory;
    final nextChip = selectedChip ?? state.selectedChip;
    final nextWishlistIds = wishlistIds ?? state.wishlistIds;
    final nextVisibleCount = visibleCount ?? state.visibleCount;

    final query = nextQuery.trim().toLowerCase();
    final filtered = nextProducts.where((product) {
      final matchesCategory =
          nextCategory == 'all' || product.category == nextCategory;

      final matchesSearch = query.isEmpty ||
          product.title.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query) ||
          product.description.toLowerCase().contains(query);

      final matchesChip = switch (nextChip) {
        ProductFilterChip.all => true,
        ProductFilterChip.topRated => product.rating.rate >= 4.0,
        ProductFilterChip.under50 => product.price < 50.0,
        ProductFilterChip.bestValue =>
          product.price <= 120.0 && product.rating.rate >= 3.5,
      };

      return matchesCategory && matchesSearch && matchesChip;
    }).toList();

    final visible = nextVisibleCount >= filtered.length
        ? filtered
        : filtered.take(nextVisibleCount).toList();
    final hasMore = filtered.length > nextVisibleCount;
    final wishlist =
        nextProducts.where((p) => nextWishlistIds.contains(p.id)).toList();

    return state.copyWith(
      status: status,
      products: nextProducts,
      filteredProducts: filtered,
      visibleProducts: visible,
      wishlistProducts: wishlist,
      hasMoreProducts: hasMore,
      searchQuery: nextQuery,
      selectedCategory: nextCategory,
      selectedChip: nextChip,
      wishlistIds: nextWishlistIds,
      activeBannerIndex: activeBannerIndex,
      visibleCount: nextVisibleCount,
      isLoadingMore: isLoadingMore,
      errorMessage: errorMessage,
      clearError: clearError,
    );
  }

  Future<void> loadProducts() async {
    state = _recompute(
      status: HomeStatus.loading,
      visibleCount: HomeState.pageSize,
      isLoadingMore: false,
      clearError: true,
    );

    try {
      final products = await ref.read(homeServiceProvider).fetchProducts();
      if (!ref.mounted) return;
      state = _recompute(
        status: HomeStatus.loaded,
        products: products,
        visibleCount: HomeState.pageSize,
        isLoadingMore: false,
        clearError: true,
      );
    } catch (e) {
      if (!ref.mounted) return;
      state = _recompute(
        status: HomeStatus.error,
        isLoadingMore: false,
        errorMessage: mapDioErrorToMessage(e),
      );
    }
  }

  /// Progressively reveals the next batch of products as the user scrolls.
  Future<void> loadMoreProducts() async {
    if (state.status == HomeStatus.loading ||
        state.isLoadingMore ||
        !state.hasMoreProducts) {
      return;
    }

    state = state.copyWith(isLoadingMore: true);
    await Future<void>.delayed(const Duration(milliseconds: 250));
    if (!ref.mounted) return;

    state = _recompute(
      visibleCount: state.visibleCount + HomeState.pageSize,
      isLoadingMore: false,
    );
  }

  void updateSearchQuery(String query) {
    state = _recompute(
      searchQuery: query,
      visibleCount: HomeState.pageSize,
    );
  }

  void selectCategory(String category) {
    state = _recompute(
      selectedCategory: category,
      visibleCount: HomeState.pageSize,
    );
  }

  void selectFilterChip(ProductFilterChip chip) {
    state = _recompute(
      selectedChip: chip,
      visibleCount: HomeState.pageSize,
    );
  }

  void setBannerIndex(int index) {
    state = state.copyWith(activeBannerIndex: index);
  }

  void toggleWishlist(int productId) {
    final next = Set<int>.from(state.wishlistIds);
    if (next.contains(productId)) {
      next.remove(productId);
    } else {
      next.add(productId);
    }
    state = _recompute(wishlistIds: next);
  }

  void quickAddToCart(Product product) {
    ref.read(cartControllerProvider.notifier).addProduct(
          product,
          selectedSize: product.isClothing ? 'M' : null,
        );
  }

  void clearFilters() {
    state = _recompute(
      searchQuery: '',
      selectedCategory: 'all',
      selectedChip: ProductFilterChip.all,
      visibleCount: HomeState.pageSize,
    );
  }
}
