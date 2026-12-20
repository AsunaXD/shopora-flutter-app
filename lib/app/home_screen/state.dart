import '../../models/product.dart';

enum HomeStatus { initial, loading, loaded, error }

enum ProductFilterChip { all, topRated, under50, bestValue }

/// Pure immutable state holder for Home screen (variables only — filtering/paging live in HomeController).
class HomeState {
  static const int pageSize = 6;

  const HomeState({
    this.status = HomeStatus.initial,
    this.products = const [],
    this.filteredProducts = const [],
    this.visibleProducts = const [],
    this.wishlistProducts = const [],
    this.hasMoreProducts = false,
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
  final List<Product> filteredProducts;
  final List<Product> visibleProducts;
  final List<Product> wishlistProducts;
  final bool hasMoreProducts;
  final String searchQuery;
  final String selectedCategory;
  final ProductFilterChip selectedChip;
  final Set<int> wishlistIds;
  final int activeBannerIndex;
  final int visibleCount;
  final bool isLoadingMore;
  final String? errorMessage;

  HomeState copyWith({
    HomeStatus? status,
    List<Product>? products,
    List<Product>? filteredProducts,
    List<Product>? visibleProducts,
    List<Product>? wishlistProducts,
    bool? hasMoreProducts,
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
      filteredProducts: filteredProducts ?? this.filteredProducts,
      visibleProducts: visibleProducts ?? this.visibleProducts,
      wishlistProducts: wishlistProducts ?? this.wishlistProducts,
      hasMoreProducts: hasMoreProducts ?? this.hasMoreProducts,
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
