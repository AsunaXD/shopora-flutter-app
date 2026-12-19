import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../provider/dio_client.dart';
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

@Riverpod(keepAlive: true)
class HomeController extends _$HomeController {
  @override
  HomeState build() {
    Future.microtask(loadProducts);
    return const HomeState(status: HomeStatus.loading);
  }

  Future<void> loadProducts() async {
    state = state.copyWith(
      status: HomeStatus.loading,
      visibleCount: HomeState.pageSize,
      isLoadingMore: false,
      clearError: true,
    );

    try {
      final products = await ref.read(homeServiceProvider).fetchProducts();
      if (!ref.mounted) return;
      state = state.copyWith(
        status: HomeStatus.loaded,
        products: products,
        visibleCount: HomeState.pageSize,
        isLoadingMore: false,
        clearError: true,
      );
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        status: HomeStatus.error,
        isLoadingMore: false,
        errorMessage: mapDioErrorToMessage(e),
      );
    }
  }

  /// Progressively reveals the next batch of products as the user scrolls.
  Future<void> loadMoreProducts() async {
    if (state.isLoading || state.isLoadingMore || !state.hasMoreProducts) return;

    state = state.copyWith(isLoadingMore: true);
    await Future<void>.delayed(const Duration(milliseconds: 250));
    if (!ref.mounted) return;

    state = state.copyWith(
      visibleCount: state.visibleCount + HomeState.pageSize,
      isLoadingMore: false,
    );
  }

  void updateSearchQuery(String query) {
    state = state.copyWith(
      searchQuery: query,
      visibleCount: HomeState.pageSize,
    );
  }

  void selectCategory(String category) {
    state = state.copyWith(
      selectedCategory: category,
      visibleCount: HomeState.pageSize,
    );
  }

  void selectFilterChip(ProductFilterChip chip) {
    state = state.copyWith(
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
    state = state.copyWith(wishlistIds: next);
  }

  void clearFilters() {
    state = state.copyWith(
      searchQuery: '',
      selectedCategory: 'all',
      selectedChip: ProductFilterChip.all,
      visibleCount: HomeState.pageSize,
    );
  }
}
