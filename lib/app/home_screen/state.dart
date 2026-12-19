import '../../models/product.dart';

enum HomeStatus { initial, loading, loaded, error }

enum ProductFilterChip { all, topRated, under50, bestValue }

class HomeState {
  static const int pageSize = 6;

  const HomeState({
    this.status = HomeStatus.initial,
    this.products = const [],
    this.searchQuery = '',
    this.selectedCategory = 'all',
    this.selectedChip = ProductFilterChip.all,
    this.wishlistIds = const {},
    this.activeBannerIndex = 0,
    this.visibleCount = pageSize,
    this.isLoadingMore = false,
    this.errorMessage,
  });

  final HomeStatus status;
  final List<Product> products;
  final String searchQuery;
  final String selectedCategory;
  final ProductFilterChip selectedChip;
  final Set<int> wishlistIds;
  final int activeBannerIndex;
  final int visibleCount;
  final bool isLoadingMore;
  final String? errorMessage;

  bool get isLoading => status == HomeStatus.loading;
  bool get hasError => status == HomeStatus.error;

  List<Product> get filteredProducts {
    final query = searchQuery.trim().toLowerCase();

    return products.where((product) {
      final matchesCategory =
          selectedCategory == 'all' || product.category == selectedCategory;

      final matchesSearch = query.isEmpty ||
          product.title.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query) ||
          product.description.toLowerCase().contains(query);

      final matchesChip = switch (selectedChip) {
        ProductFilterChip.all => true,
        ProductFilterChip.topRated => product.rating.rate >= 4.0,
        ProductFilterChip.under50 => product.price < 50.0,
        ProductFilterChip.bestValue =>
          product.price <= 120.0 && product.rating.rate >= 3.5,
      };

      return matchesCategory && matchesSearch && matchesChip;
    }).toList();
  }

  /// Lazily sliced view of [filteredProducts] expanded automatically as the user scrolls.
  List<Product> get visibleProducts {
    final filtered = filteredProducts;
    if (visibleCount >= filtered.length) return filtered;
    return filtered.take(visibleCount).toList();
  }

  bool get hasMoreProducts => filteredProducts.length > visibleCount;

  List<Product> get wishlistProducts =>
      products.where((p) => wishlistIds.contains(p.id)).toList();

  bool isWishlisted(int productId) => wishlistIds.contains(productId);

  HomeState copyWith({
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
    return HomeState(
      status: status ?? this.status,
      products: products ?? this.products,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedChip: selectedChip ?? this.selectedChip,
      wishlistIds: wishlistIds ?? this.wishlistIds,
      activeBannerIndex: activeBannerIndex ?? this.activeBannerIndex,
      visibleCount: visibleCount ?? this.visibleCount,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
